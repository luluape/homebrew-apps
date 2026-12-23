import json, re, urllib.request
from pathlib import Path

def render(token, spec, release):
    repo, name, pattern = spec[:3]
    options = spec[3] if len(spec) == 4 else {}
    arm_only = options.get("arm_only", False)
    macos = options.get("macos")
    arch_names = options.get("arch_names", {})
    architectures = ("arm64",) if arm_only else ("arm64", "x86_64")
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(r"v[0-9]+(?:\.[0-9]+)+", tag):
        raise ValueError(tag)
    version = tag[1:]
    base = f"https://github.com/{repo}"
    hashes = []
    for arch in architectures:
        filename = pattern.format(version=version, arch=arch_names.get(arch, arch))
        asset, = [x for x in release["assets"] if x["name"] == filename]
        if asset["browser_download_url"] != f"{base}/releases/download/{tag}/{filename}" or not re.fullmatch("sha256:[a-f0-9]{64}", asset.get("digest") or ""):
            raise ValueError(filename)
        hashes.append(asset["digest"][7:])
    file = pattern.format(version="#{version}", arch="arm64" if arm_only else "#{arch}")
    if arm_only:
        arch_line = ""
        sha_lines = f'  sha256 "{hashes[0]}"'
    else:
        arm_name = arch_names.get("arm64", "arm64")
        intel_name = arch_names.get("x86_64", "x86_64")
        arch_line = f'  arch arm: "{arm_name}", intel: "{intel_name}"\n\n'
        sha_lines = f'  sha256 arm:   "{hashes[0]}",\n         intel: "{hashes[1]}"'
    requirements = "  depends_on arch: :arm64\n" if arm_only else ""
    if macos:
        requirements += f"  depends_on macos: :{macos}\n"
    if requirements:
        requirements = "\n" + requirements
    return f'''cask "{token}" do
{arch_line}  version "{version}"
{sha_lines}

  url "{base}/releases/download/v#{{version}}/{file}"
  name "{name}"
  homepage "{base}"
{requirements}
  app "{name}.app"
end
'''

def update(token, spec, release):
    path = Path("Casks", token + ".rb")
    new = render(token, spec, release)
    if path.exists():
        old = path.read_text()
        if old == new:
            return
        def number(data):
            return tuple(map(int, re.search(r'  version "([0-9.]+)"', data)[1].split(".")))
        if number(new) <= number(old):
            raise ValueError("Review downgrade or changed same-version release: " + token)
    path.write_text(new)

if __name__ == "__main__":
    for token, spec in json.loads(Path("apps.json").read_text()).items():
        with urllib.request.urlopen(f"https://api.github.com/repos/{spec[0]}/releases/latest", timeout=30) as response:
            update(token, spec, json.load(response))
