project_name=""
version="0.1.0"

export_flag=false
run_flag=false

linux_flag=true
windows_flag=true
web_flag=true

while getopts "ehrt:" option; do
  case $option in
    e)
      export_flag=true
    ;;
    h)
      echo -e "\033[1musage:\033[0m\n    ./build.sh [options]\n"
      echo -e "\033[1mOptions\033[0m"
      echo "    -e             Export to Itch.io"
      echo "    -h             Display this help message."
      echo "    -r             Runs"
      echo "    -t [target]    Specifies a build target (builds all if blank)"
      echo "        targets:"
      echo "            - linux"
      echo "            - web"
      echo -e "            - windows\n"
      exit 0
    ;;
    r)
      run_flag=true
    ;;
    t)
      target=$OPTARG
      case $target in
        "linux")
        windows_flag=false;
        web_flag=false;
        ;;
        "windows")
        linux_flag=false;
        web_flag=false;
        ;;
        "web")
        linux_flag=false;
        windows_flag=false;
        ;;
      esac
    ;;
  esac
done

rm -r ./out
mkdir ./out
mkdir ./out/web
mkdir ./out/linux
mkdir ./out/win32

# Place Extra build instructions here. Importing licence files etc.

if $linux_flag; then
  godot --export-release "Linux" out/linux/$project_name.x86_64
fi

if $web_flag; then
  godot --export-release "Web" out/web/index.html
fi

if $windows_flag; then
  godot --export-release "Windows Desktop" out/win32/$project_name.exe
fi

if $export_flag; then
  if $web_flag; then
    butler push ./out/web/   gtea/$project_name:web   --userversion $version
  fi

  if $linux_flag; then
    butler push ./out/linux/ gtea/$project_name:linux --userversion $version
  fi

  if $windows_flag; then
    butler push ./out/win32/ gtea/$project_name:win32 --userversion $version
  fi
fi

if $run_flag; then
  ./out/linux/$project_name.x86_64
fi
