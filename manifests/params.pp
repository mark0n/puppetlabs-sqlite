# === Class: sqlite::param
#
# This module manages sqlite parameters
#
# === Parameters:
#
# There are no default parameters for this class.
#
# === Variables
#
# $package
#   Dynamically set depending on OS
# $ensure
#   Defaults to present
#
# === Actions:
#
# === Requires:
#
# Sample Usage:
#
# This class file is not called directly
class sqlite::params {

  $package = $facts['os']['family'] ? {
    'Debian' => 'sqlite3',
    'RedHat' => 'sqlite',
    default  => fail("Module ${module_name} is not supported on ${facts['os']['family']}"),
  }

  $ensure = 'present'

}
