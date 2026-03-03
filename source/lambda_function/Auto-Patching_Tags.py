import boto3
import os
import datetime as dt

def lambda_handler(event, context):
    ec2 = boto3.client('ec2')

    PAM_INSTANCE_IDS_1A = os.environ.get("PAM_INSTANCE_IDS_1A", "")
    PAM_INSTANCE_IDS_1B = os.environ.get("PAM_INSTANCE_IDS_1B", "")
    DOM_INSTANCE_IDS_1A = os.environ.get("DOM_INSTANCE_IDS_1A", "")
    DOM_INSTANCE_IDS_1B = os.environ.get("DOM_INSTANCE_IDS_1B", "")

    # Convert to lists
    PAM_INSTANCE_IDS_1A = PAM_INSTANCE_IDS_1A.split(",") if PAM_INSTANCE_IDS_1A else []
    PAM_INSTANCE_IDS_1B = PAM_INSTANCE_IDS_1B.split(",") if PAM_INSTANCE_IDS_1B else []
    DOM_INSTANCE_IDS_1A = DOM_INSTANCE_IDS_1A.split(",") if DOM_INSTANCE_IDS_1A else []
    DOM_INSTANCE_IDS_1B = DOM_INSTANCE_IDS_1B.split(",") if DOM_INSTANCE_IDS_1B else []


 
    # Get current year and month
    today = dt.date.today()
    year, month = today.year, today.month
 
    # Calculate the 4th Tuesday of the month
    first_day = dt.date(year, month, 1)
    first_tuesday = first_day + dt.timedelta(days=(1 - first_day.weekday() + 7) % 7)
    fouth_tuesday = first_tuesday + dt.timedelta(weeks=3)
    patching_date = fouth_tuesday.strftime("%d[06-12]")  # Format as DD[HH-HH]
    
    #Calculate the 3rd tuesday of the month
    first_tuesday = first_day + dt.timedelta(days=(1 - first_day.weekday() + 7) % 7)
    third_tuesday = first_tuesday + dt.timedelta(weeks=2)
    patching_date_tues = third_tuesday.strftime("%d[06-12]")  # Format as DD[HH-HH]
    
    #Calculate the 3rd Monday of the month
    first_monday = first_day + dt.timedelta(days=(0 - first_day.weekday() + 7) % 7)
    third_monday = first_monday + dt.timedelta(weeks=2)
    patching_date_mon =  third_monday.strftime("%d[06-12]") # Format as DD/MM/YYYY
    
    #Calculate the 3rd Wednesday of the month
    first_wednesday = first_day + dt.timedelta(days=(2 - first_day.weekday() + 7) % 7)
    third_wednesday = first_wednesday + dt.timedelta(weeks=2)
    patching_date_wed = third_wednesday.strftime("%d[06-12]") # Format as DD/MM/YYYY
 
    if PAM_INSTANCE_IDS_1B:
        # Apply the patching tag to the specified instances
        ec2.create_tags(
            Resources=PAM_INSTANCE_IDS_1B,
            Tags=[{'Key': 'Patch Group', 'Value': patching_date}]
        )
            
    if PAM_INSTANCE_IDS_1A:
        # Apply the patching tag to the specified instances
        ec2.create_tags(
            Resources=PAM_INSTANCE_IDS_1A,
            Tags=[{'Key': 'Patch Group', 'Value': patching_date_tues}]
        )
    
    if DOM_INSTANCE_IDS_1A:
        # Apply the patching tag to the specified instances
        ec2.create_tags(
            Resources=DOM_INSTANCE_IDS_1A,
            Tags=[{'Key': 'Patch Group', 'Value': patching_date_mon}]
        )    
    
    if DOM_INSTANCE_IDS_1B:
        # Apply the patching tag to the specified instances
        ec2.create_tags(
            Resources=DOM_INSTANCE_IDS_1B,
            Tags=[{'Key': 'Patch Group', 'Value': patching_date_wed}]
        )	
       
    else:
        return "No instances specified for tagging."