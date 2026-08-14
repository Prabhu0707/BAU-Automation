import json
import os
import sys
import pathlib
import requests
import random
import string
import time
from jproperties import Properties
from robot.api.deco import keyword
from dotenv import load_dotenv
# from property_file import property_file
from urllib.parse import urlencode

from robot.api.deco import keyword


class api_utils:
    @keyword
    def get_bulk_default_features_dictionary(self,number_of_features_needed):
        ROOT_DIR = os.path.abspath(os.curdir)
        file = open(ROOT_DIR+ os.sep + "resources" + os.sep + "json" + os.sep + "default_features.json",
                    encoding="utf8")
        data = json.load(file)
        default_features_dict={}
        for i in range(0,int(number_of_features_needed)):
            default_features_dict.__setitem__(data['features'][i]['title'],data['features'][i]['id'])
        
        return default_features_dict
    
    
    @keyword
    def convert_dictionary_to_form_data(self, dictionary):
        return urlencode(dictionary)

    @keyword
    def hit_multi_part_form_data_api(self, method_type, url, payload, headers):
        files = []
        response = requests.request(method_type, url, headers=headers, data=payload, files=files)
        print(response.json())
        assert response.status_code == 200
        return response.json()

    @keyword
    def explicit_api_call(self, method_type, url, headers, payload, status_code: int, wait_time: int = 10):
        global response
        start_time = time.time()
        while time.time() <= start_time + wait_time:
            response = requests.request(method_type, url, headers=headers, data=payload)
            resp_status = response.status_code
            if resp_status == status_code:
                break
        return response.json()

    @keyword
    def get_content_type(self, file_extension):
        file_extension = file_extension.lower()
        if file_extension == "pdf":
            return "application/pdf"
        elif file_extension == "csv":
            return "text/csv"
        elif file_extension == "xls":
            return "application/vnd.ms-excel"
        elif file_extension == "xlsx":
            return "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
        elif file_extension == "doc":
            return "application/msword"
        elif file_extension == "docx":
            return "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
        elif file_extension == "txt":
            return "text/plain"
        elif file_extension == "jpg" or file_extension == "jpeg":
            return "image/jpeg"
        elif file_extension == "png":
            return "image/png"
        elif file_extension == "mp4":
            return "video/mp4"
        elif file_extension == "zip":
            return "application/zip"
        elif file_extension == "ppt":
            return "application/vnd.ms-powerpoint"
        elif file_extension == "pptx":
            return "application/vnd.openxmlformats-officedocument.presentationml.presentation"
        elif file_extension == "html":
            return "text/html"
        elif file_extension == "json":
            return "application/json"
        elif file_extension == "wav":
            return "audio/wav"
        elif file_extension == "mp3":
            return "audio/mpeg"
        else:
            return "application/octet-stream"

    @keyword
    def upload_a_file(self, file_path, url, headers,  form_field_name, file_ext='txt', data=None):
        file = os.getcwd() + file_path
        file_name = file_path.split('/')[-1]
        file_type = api_utils.get_content_type(self, file_ext)
        files = [
            (f'{form_field_name}', (file_name, open(
                file, 'rb'), file_type))]
        response = requests.post(url, headers=headers,  files=files, data=data)
        if response.status_code == 200:
            return response.json()
        else:
            return response.status_code

   

    @keyword
    def upload_now_branding(self, url, path, token):
        payload = {'attachment_type': 'logo_attachments','branding[logo_name]': '','file_attributes[0][file_name]': 'Man_Image.png'}
        files=[
            ('file_attributes[0][file]',('Man_Image.png',open(path,'rb'),'image/png'))]
        headers = {
            'authtoken': token
            }
        response = requests.request("PUT", url, headers=headers, data=payload, files=files)
        print(response.text)
        return  response
