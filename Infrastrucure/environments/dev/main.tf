module "resource_group" {
  source = "../../modules/resource_group"
  rgs    = var.rgs
}

module "storage_account" {
  depends_on = [module.resource_group]
  source     = "../../modules/storage_account"
  stg        = var.stg

}

module "container" {
  depends_on = [module.storage_account]
  source     = "../../modules/container"
  cont       = var.cont
  stgid      = module.storage_account.st-object
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../modules/virtual_network"
  vnet       = var.vnet
  rg-details = module.resource_group.rg-object
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../modules/subnet"
  snet       = var.snet
  vnet-name  = module.virtual_network.vnet-object
}

module "public_ip" {
  depends_on = [module.virtual_network]
  source = "../../modules/public_ip"
  pip = var.pip
  rg-details = module.resource_group.rg-object
}

module "virtual_machine" {
  depends_on = [module.subnet,module.public_ip]
  source = "../../modules/virtual_machine"
  nic = var.nic
  rg-details = module.resource_group.rg-object
  snet_details = module.subnet.snet-object
  pip_details = module.public_ip.pip-object
}