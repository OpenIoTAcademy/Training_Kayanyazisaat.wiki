#!/bin/sh

#  Copyright 2020 Ibrahim USLAN(IBeRyUS) - mixer_opq@hotmail.com
#  
#  Licensed under the Apache License, Version 2.0 (the "License");
#  you may not use this file except in compliance with the License.
#  You may obtain a copy of the License at
#  
#     http://www.apache.org/licenses/LICENSE-2.0
#  
#  Unless required by applicable law or agreed to in writing, software
#  distributed under the License is distributed on an "AS IS" BASIS,
#  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#  See the License for the specific language governing permissions and
#  limitations under the License.

#  Msys2 platformunda kurulumlari yapar.
tool_path=/c/ARM/gcc-arm-none-eabi-7/bin/
bash_old=$(cat ~/.bashrc | grep -w '^PATH=$PATH')

if [ -z "$bash_old" ]; then
   bash_old='PATH=$PATH'
   echo $bash_old >> ~/.bashrc
fi

pacman -S make cmake nano jsoncpp-devel p7zip mingw-w64-x86_64-gcc mingw-w64-x86_64-ruby mingw-w64-x86_64-gdb openssh vim --noconfirm --needed

gem install ceedling

cd /c
mkdir ARM
cd ARM
echo "ARM derleyici indiriliyor. Lutfen bekleyin..."
wget https://developer.arm.com/-/media/Files/downloads/gnu-rm/7-2018q2/gcc-arm-none-eabi-7-2018-q2-update-win32.zip
echo "ARM derleyici dosyalari cikartiliyor. Lutfen bekleyin..."
7z x gcc-arm-none-eabi-7-2018-q2-update-win32.zip -ogcc-arm-none-eabi-7 -aoa
rm gcc-arm-none-eabi-7*.zip

kontrol=$(echo "$bash_old" | grep -ow $tool_path)
if [ "$kontrol" == "$tool_path" ]; then
   echo "ARM toolchain PATH girdisi var."
else
   echo "ARM toolchain PATH girdisi ekleniyor."
   bash_new=$bash_old":"$tool_path
   sed -i "s%"$bash_old"%"$bash_new"%g" $HOME/.bashrc
   bash_old=$bash_new
fi

echo "Kurulum tamamlandi. Lutfen Terminali tekrar baslatin." 
