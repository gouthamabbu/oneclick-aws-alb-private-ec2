🏗 One-Click Private REST API Deployment (Terraform + AWS)

A one-click Infrastructure-as-Code deployment of a private REST API hosted on EC2 inside private subnets.
Traffic is routed securely using an Application Load Balancer and Auto Scaling Group.
CloudWatch is used for log monitoring.


---

📌 Architecture

<img width="971" height="189" alt="image" src="https://github.com/user-attachments/assets/61bda9e4-2ec6-442a-9306-1b278ceb0fc2" />


AWS Components:

VPC with 2 Public + 2 Private Subnets

Internet Gateway + NAT Gateway

Application Load Balancer

Auto Scaling Group + Launch Template

Private EC2 Instances (no public IP)

CloudWatch Logs

IAM Role for EC2 (SSM + CloudWatch Agent)

Security Groups (Least access)



---

📁 Repo Structure

terraform/   - Infra as Code  

app/         - REST API application code  

scripts/     - deploy / destroy / test scripts  

README.md  



---

🚀 Deployment

cd terraform  

terraform init  

terraform apply -auto-approve  


Terraform output will provide the ALB URL.   



---

🧪 Testing

ALB=$(terraform output -raw alb_dns_name)  

curl http://$ALB/  

curl http://$ALB/health  


Expected:  


Simple REST API is running  


ok  



---

♻️ Teardown

To avoid AWS charges:

terraform destroy -auto-approve


---

📷 Screenshots





ALB HTTP test (/ & /health)

<img width="1920" height="375" alt="image" src="https://github.com/user-attachments/assets/9805cfb4-9bef-4423-9880-398caae7f2ac" />  



<img width="1920" height="326" alt="image" src="https://github.com/user-attachments/assets/3754478b-0380-4ca5-9d31-5d0fa69c57e8" />  





ALB  

<img width="1920" height="935" alt="image" src="https://github.com/user-attachments/assets/0eff46e8-e53e-48f6-867b-1b0840c3114a" />  





ALB Security Group  

<img width="1920" height="948" alt="image" src="https://github.com/user-attachments/assets/9002ecf6-04f1-459b-a4ef-8bf81e515abf" />  





Target Group → Healthy instances  

<img width="1920" height="944" alt="image" src="https://github.com/user-attachments/assets/0ca376c2-42ce-42e0-a884-051f111058e3" />  





ASG  

<img width="1920" height="938" alt="image" src="https://github.com/user-attachments/assets/89de5572-d722-4161-8ebb-0fd39b71fce9" />  





NAT Gateway  

<img width="1920" height="938" alt="image" src="https://github.com/user-attachments/assets/e2c848aa-0902-4c42-9415-fbb79c5e2694" />  






Internet Gateway  

![IGW](https://github.com/user-attachments/assets/f523bbff-7968-4e16-94b9-2668c862d6b6)  






CloudWatch Log Group + Log Stream  

<img width="1920" height="939" alt="image" src="https://github.com/user-attachments/assets/73c127dc-d77c-4fb6-99ae-e7f158c4570d" />    





Private EC2 → No Public IP + IAM role visible  

<img width="1920" height="943" alt="image" src="https://github.com/user-attachments/assets/8f38acc9-e6f0-49fd-9eb1-86d308e800c0" />  





EC2 Security Group  

<img width="1920" height="939" alt="image" src="https://github.com/user-attachments/assets/21e29f98-ae6b-4376-993e-8831a438a82b" />  





VPC Subnets + Route Tables (public + private)  

![VPC_Details](https://github.com/user-attachments/assets/f7a3769a-c297-4d79-a058-0529ec607f19)  






Terraform Apply complete screenshot  

<img width="1360" height="821" alt="image" src="https://github.com/user-attachments/assets/d011a420-8632-4a75-980f-7f4cd88ca6d3" />  





Terraform Destroy complete screenshot  


<img width="1292" height="469" alt="image" src="https://github.com/user-attachments/assets/6c7716a5-4339-4482-b86a-0016fef4191b" />  











---
