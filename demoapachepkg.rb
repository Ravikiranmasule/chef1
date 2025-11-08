package 'apache2' do
  action :install
end
file '/var/www/html/index.html' do
  content 'Welcome to home via chef apache2 BOSS ravi'
  mode '0644'
  action :create
  notifies :restart, 'service[apache2]', :delayed
end
service 'apache2' do
  action [:enable, :start]
end
