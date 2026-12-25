module "resource_group" {
  source = "../../modules/resource_group"
  rgs    = var.rgs
}

module "vnet" {
  source     = "../../modules/vnet"
  vnets      = var.vnets
  depends_on = [module.resource_group]
}

module "subnet" {
  source     = "../../modules/subnet"
  subnets    = var.subnets
  depends_on = [module.vnet]
}

module "nsg" {
  source     = "../../modules/nsg"
  nsgs       = var.nsgs
  subnet_ids = module.subnet.subnet_ids
  depends_on = [module.resource_group]
}

module "public_ip" {
  source     = "../../modules/public_ip"
  public_ips = var.public_ips
  depends_on = [module.resource_group]
}

module "nic" {
  source        = "../../modules/nic"
  nics          = var.nics
  subnet_ids    = module.subnet.subnet_ids
  public_ip_ids = module.public_ip.public_ip_ids
}

module "vm" {
  source         = "../../modules/vm"
  vms            = var.vms
  ssh_public_key = var.ssh_public_key
  nic_ids        = module.nic.nic_ids
  depends_on     = [module.nsg]
}

output "public_ips" {
  value = module.public_ip.ip_addresses
}

