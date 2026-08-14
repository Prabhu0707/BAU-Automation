import os
import requests
from robot.api.deco import keyword, library

"""
author: Chandan Mishra
mailsac and email operation api filtering code is written in this file
"""
@library
class email_ops:
    @keyword
    def get_link_from_email_using_subject(self,subject_text,index=0):
        headers = {'accept': 'application/json','Mailsac-Key': os.environ.get('studio.mailsac.token')}
        mailsac_subject_api=os.environ.get('studio.mailsac.api')+subject_text
        response=requests.get(url=mailsac_subject_api,headers=headers)
        return response.json()['messages'][index]['links'][index]