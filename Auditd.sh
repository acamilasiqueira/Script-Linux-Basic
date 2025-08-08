# Debian/Ubuntu
sudo apt install auditd -y

# RHEL/CentOS
sudo yum install audit -y

sudo systemctl enable auditd
sudo systemctl start auditd


sudo auditctl -w /etc/shadow -p rwxa -k acesso_sensivel


# Verificar regras ativas
sudo auditctl -l

# Buscar por chave
sudo ausearch -k acesso_sensivel

# Relatório geral por arquivo
sudo aureport -f


tail -Fn0 /var/log/audit/audit.log | \
while read line; do
  echo "$line" | grep "acesso_sensivel" && \
  echo "Alerta de acesso!" | mail -s "Auditd Alert" seuemail@empresa.com
done