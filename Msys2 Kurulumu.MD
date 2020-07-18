## Msys2 platform

Msys2 projelerimizde tüm CI işlemlerini uygulayacağımız terminal olacaktır. CYGWIN ve GitBash
gibi Msys2 de terminal olarak mintty kullanıyor. [Buradan](https://www.msys2.org/) Msys2 
indirebilirsiniz. Kurulum için bu sayfada anlatılanları uygulayın. 64 bit sürümü indirirseniz
kurulum klasörü varsayılan olarak **C:\msys64** gelecektir. Sitede 32bit kurulumu göstermişler
bu farktan dolayı klasör yolunu değiştirmeyin.

![Msys2_Web](msys2_1.png)

Kurulum tamamlandıktan sonra başlat menüsünden **Msys2 MinGW 64-bit** programını çalıştırın.
Gelen ekranda aşağıdaki komut ile ilk kurulum scriptini indirin.

**wget https://github.com/OpenIoTAcademy/Training_Kayanyazisaat/wiki/ilk_kurulum_script.sh**

İndirme işlemi bittikten sonra

`./ilk_kurulum_script.sh` 

komutunu vererek otomatik kurulumu başlatın.

![Msys2_script](msys2_2.png)
