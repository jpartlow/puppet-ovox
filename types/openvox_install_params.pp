# Parameters defining OpenVox agent version for the
# ovox::install_openvox plan.
#
# Keys:
# - openvox_version: The version of OpenVox to install. If installing
#   a released version, major version must match openvox_collection,
#   or 'latest' to install latest version from collection.
# - openvox_collection: The collection of OpenVox to install from.
#   ('openvox7', 'openvox8', etc.).
# - openvox_released: Whether to install released packages from
#   the given openvox_collection via the system package manager,
#   or to download and install a pre-release openvox_version package
#   from the openvox_artifacts_url for dev testing.
# - openvox_artifacts_url: The URL to the OpenVox artifacts server.
#   Generally this can be skipped if the packages you are looking for
#   are on the artifacts.voxpupuli.org server.
# - manage_release_package: If set false, does not install the release
#   package. This can save time when installing multiple openvox
#   packages on a node, or when openvox repository configuration is
#   managed separately.
type Ovox::Openvox_install_params = Struct[{
  Optional[openvox_version]        => Ovox::Openvox_version,
  Optional[openvox_collection]     => Ovox::Openvox_collection,
  Optional[openvox_released]       => Boolean,
  Optional[openvox_artifacts_url]  => Optional[Stdlib::HTTPUrl],
  Optional[manage_release_package] => Boolean,
}]
