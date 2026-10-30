Q1:
PS C:\Users\Lenovo\Desktop\2024900807_devops\DevOps_01\EX_02> scp hello.txt shell-vm
1 file(s) copied.

There is a new file named shell-vm in the current folder and content is came from hello.txt, and no error appears

Q2:
lyb@shell-vm:~$ apt update
正在读取软件包列表... 完成
E: 无法打开锁文件 /var/lib/apt/lists/lock - open (13: 权限不够)
E: 无法对目录 /var/lib/apt/lists/ 加锁
W: 用 unlink 删除文件 /var/cache/apt/pkgcache.bin 出错 - RemoveCaches (13: 权限不够)
W: 用 unlink 删除文件 /var/cache/apt/srcpkgcache.bin 出错 - RemoveCaches (13: 权限不够)

apt modifies a system-wide database in /var/lib/apt/lists, and that file belongs to root. Without admin rights the open fails with error 13 (permission denied)

Q3:
apt update only downloads the list of available packages and versions. It installs nothing and upgrades nothing. apt install then uses those lists to find the package. If the lists are old, apt may not find a package that exists, or install an outdated version, and dependency resolution can fail.
