provider "google" {
    project = var.project_id
    region = var.region
  
}


# call a module vpc
module "vpc" {
    source = "./vpc"
    vpc_name = var.vpc_name1
}

#call to subnet
module "subnet" {
    source = "./subnetwork"
    subnet_name = var.subnet_name1
    subnet_range =var.subnet_range1
    region = var.region
    vpc_id = module.vpc.vpc_id

}
 
module "vm" {
    source = "./gce"
    vm_name =  var.vm_name1
    zone = var.zone1
    machine_type = var.machine_type1
    subnet_id =  module.subnet.subnet_id
    
  
}







 

 