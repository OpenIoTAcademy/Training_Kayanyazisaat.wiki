## Python Kurulumu

[Pyhton](https://www.python.org/) Resmi sitesinden 32-bit versiyonunu indirip kurun.
Ana sayfadaki download linki 32-bit olarak gelecektir. 32-bit kurmanız kullanılacak
kütüphanelerde sorun çıkmasını azaltacaktır. Bir çok Python kütüphanesi maalesef 64 bit uyumlu
değil.

![Python_websitesi](python_1.png)

Kuruluma başladığınızda aşağıdaki ekran gelecek. Customize installation ile devam edin.

![Python_custom](python_2.png)

Advanced Options sekmesinde kurulum yolunu C:\Python38 olarak değiştirin.
Add Python to env... seçeneğini de seçin ve Install ile kuruluma başlayın.

![Python_options](python_3.png)

Kurulumdan sonra komut satırına geçin. komut satırında 

**pip install setuptools -U** komutunu verip setuptools update edin.

![Pip_setuptools](python_4.png)

**pip install gcovr** komutu ile gcovr paketini kurun

![Pip_gcovr](python_5.png)
