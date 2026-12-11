#!/usr/bin/env sh

# Validates string to be one of the possible values (emulating enum data type).
# Parameters:
# 1. (Required) Param name to display it correctly in the error message for the
#    users.
# 2. (Required) Param value that will be validated.
# 3. (Required) Possible values for the param value to be valid.
#
# Usage examples:
# check_enum "my-bool-param" "true" "true,false"
# check_enum "my-days-of-week-param" "wed" "mon,tue,wed,thu,fri,sat,sun"
check_enum() {
  case ",${3}," in
    *",${2},"*)
      ;;
    *)
      msg="\"${1}\" parameter is invalid. Possible values: $(echo "${3}" | sed 's/,/, /g')."
      echo "::error title=Invalid parameter::${msg}"
      exit 1
      ;;
  esac
}

# Validates "version" parameter to be "latest" or a GnuCOBOL version in
# X.Y or X.Y.Z format (e.g. "3.2", "3.1.2").
check_version() {
  if ! echo "${1}" | grep -Eq '^(latest|[0-9]+\.[0-9]+(\.[0-9]+)?)$'; then
    msg="\"version\" parameter is invalid. Possible values: latest or a version"
    msg="${msg} in X.Y or X.Y.Z format (e.g. \"3.2\")."
    echo "::error title=Invalid parameter::${msg}"
    exit 1
  fi
}

main() {
  input_version="${1}"
  input_force="${2}"

  check_version "${input_version}"
  check_enum "force" "${input_force}" "true,false"
}

main "$@"
