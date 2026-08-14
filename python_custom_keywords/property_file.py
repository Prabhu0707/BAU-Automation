import os
import sys

import requests
import datetime;
from jproperties import Properties
from robot.api.deco import library
from robot.api.deco import keyword

# Author: Shubham Mathur
# Put all your utilities here that require programmatic approach
@library
class property_file:
    # change the env to load the property file accordingly, like stage, prod, beta
    env = os.environ.get('ENV', "stage")
    # print('*****env=' + env)
    ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    print("Root dir:" + ROOT_DIR)
    configs = Properties()
    prop_file=ROOT_DIR + os.sep+"resources"+os.sep+"property_files" +os.sep+ env + ".properties"
    print(prop_file)
    with open(prop_file, 'rb') as read_prop:
        configs.load(read_prop)

    @keyword
    def get_data_from_property_file(cls,property_name):
        return property_file.configs.get(property_name).data

    # @classmethod
    # @keyword
    # def get_studio_api_base_url(cls):
    #     studio_api_base_url = property_file.configs.get('studio.api.baseUrl').data
    #     # print("studio_api_base_url=" + studio_api_base_url)
    #     return studio_api_base_url

    @classmethod
    @keyword
    def get_product_listing_api_url(cls):
        product_listing_api_url = property_file.configs.get('engineer.ai.builder.productlistingAPI_URL').data
        return product_listing_api_url

    @classmethod
    @keyword
    def get_token_id_api_url(cls):
        get_token_id_api_url= property_file.configs.get('engineer.ai.builder.tokenID_URL').data
        return get_token_id_api_url

    @classmethod
    @keyword
    def get_studio_username(cls):
        studio_username = property_file.configs.get('studio.inr.username').data
        print("studio_username INR=" + studio_username)
        return studio_username
    
    @classmethod
    @keyword
    def get_studio_canadian_username(cls):
        candian_username = property_file.configs.get('studio.canada.username').data
        print("candian_username = "+ candian_username)
        return candian_username
    
    @classmethod
    @keyword
    def get_studio_euro_username(cls):
        euro_username = property_file.configs.get('studio.euro.username').data
        print('studio.euro.username = '+euro_username)
        return euro_username
    
    @classmethod
    @keyword
    def get_studio_uae_username(cls):
        uae_username = property_file.configs.get('studio.uae.username').data
        print('studio.uae.username = '+uae_username)
        return uae_username

    @classmethod
    @keyword
    def get_studio_pound_username(cls):
        pound_username = property_file.configs.get('studio.pound.username').data
        print('studio.pound.username = '+pound_username)
        return pound_username
    
    @classmethod
    @keyword
    def get_studio_ringgit_username(cls):
        username = property_file.configs.get('studio.ringgit.username').data
        print('studio.pound.username = '+username)
        return username
    
    @classmethod
    @keyword
    def get_studio_yen_username(cls):
        username = property_file.configs.get('studio.yen.username').data
        print('studio.pound.username = '+username)
        return username
    
    @classmethod
    @keyword
    def get_studio_sar_username(cls):
        username = property_file.configs.get('studio.sar.username').data
        print('studio.sar.username = '+username)
        return username

    @classmethod
    @keyword
    def get_studio_sgd_username(cls):
        username = property_file.configs.get('studio.sgd.username').data
        print('studio.sar.username = '+username)
        return username
    
    @classmethod
    @keyword
    def get_studio_pound_cpe_username(cls):
        studio_pound_cpe_username = property_file.configs.get('studio.pound.cpe.username').data
        print("studio_pound_cpe_username=" + studio_pound_cpe_username)
        return studio_pound_cpe_username

    @classmethod
    @keyword
    def get_studio_usd_ep_username(cls):
        studio_usd_ep_username = property_file.configs.get('studio.usd.ep.username').data
        print("studio_username eP USD=" + studio_usd_ep_username)
        return studio_usd_ep_username

    @classmethod
    @keyword
    def get_studio_INR_cpe_username(cls):
        studio_inr_cpe_username = property_file.configs.get('studio.inr.cpe.username').data
        print("studio_username cpe INR=" + studio_inr_cpe_username)
        return studio_inr_cpe_username
    
    @classmethod
    @keyword
    def get_studio_USD_cpe_username(cls):
        studio_usd_cpe_username = property_file.configs.get('studio.usd.cpe.username').data
        print("studio_username cpe USD=" + studio_usd_cpe_username)
        return studio_usd_cpe_username

    @classmethod  
    @keyword
    def get_studio_inr_ep_username(cls):
        studio_inr_ep_username = property_file.configs.get('studio.inr.ep.username').data
        print("studio_username eP INR=" + studio_inr_ep_username)
        return studio_inr_ep_username
        
    @classmethod
    @keyword
    def get_invalid_studio_username(cls):
        studio_username = property_file.configs.get('studio.invalid.username').data
        print("studio.invalid.username=" + studio_username)
        return studio_username

    @classmethod
    @keyword
    def get_studio_username_usd(cls):
        studio_username_usd = property_file.configs.get('studio.usd.username').data
        print("studio_username USD=" + studio_username_usd)
        return studio_username_usd

    @classmethod
    @keyword
    def get_studio_password(cls):
        studio_password = os.environ.get('LOGIN_PASSWD','test1234')
        return studio_password
        
    @classmethod
    @keyword
    def get_invalid_studio_password(cls):
        studio_password = os.environ.get('LOGIN_PASSWD','test')
        return studio_password
    
    @classmethod
    @keyword
    def get_env(self):
        return property_file.env

    # @classmethod
    # @keyword
    # def get_studio_pro_template_from_property_file(self):
    #     studio_pro_template = property_file.configs.get('studio.pro.template').data
    #     print("studio_pro_template=" + studio_pro_template)
    #     return studio_pro_template

    # @classmethod
    # @keyword
    # def get_studio_prototype_template_from_property_file(self):
    #     studio_prototype_template = property_file.configs.get('studio.prototype.template').data
    #     print("studio_prototype_template=" + studio_prototype_template)
    #     return studio_prototype_template

    # @classmethod
    # @keyword
    # def get_studio_store_monthly_template_from_property_file(self):
    #     studio_store_template = property_file.configs.get('studio.store.monthly.template').data
    #     print("studio_store_template=" + studio_store_template)
    #     return studio_store_template

    @classmethod
    @keyword
    def get_studio_other_email_username_from_property_file(self):
        studio_otheremail_username= property_file.configs.get('studio.otheremail.username').data
        print("studio_otheremail_username=" + studio_otheremail_username)
        return studio_otheremail_username

    # @classmethod
    # @keyword
    # def get_studio_store_upfront_template_from_property_file(self):
    #     studio_store_template = property_file.configs.get('studio.store.upfront.template').data
    #     print("studio_store_template=" + studio_store_template)
    #     return studio_store_template

    @classmethod
    @keyword
    def get_studio_pro_template_description_from_property_file(self):
        studio_pro_template_description = property_file.configs.get('studio.pro.template.description').data
        print("studio_pro_template_description=" + studio_pro_template_description)
        return studio_pro_template_description

    @classmethod
    @keyword
    def get_studio_cpe_username_INR(self):
        studio_cpe_username_INR = property_file.configs.get('studio.inr.cpe.username').data
        print("studio_cpe_username_INR=" + studio_cpe_username_INR)
        return studio_cpe_username_INR

    @classmethod
    @keyword
    def get_studio_cpe_username_USD(self):
        studio_cpe_username_USD = property_file.configs.get('studio.usd.cpe.username').data
        print("studio_cpe_username_USD=" + studio_cpe_username_USD)
        return studio_cpe_username_USD

    @classmethod
    @keyword
    def get_studio_ep_username_INR(self):
        studio_ep_username_INR = property_file.configs.get('studio.inr.ep.username').data
        print("studio_ep_username_INR=" + studio_ep_username_INR)
        return studio_ep_username_INR
    
    # env = os.environ.get('ENV', "stage")
    # # print('*****env=' + env)
    #
    # ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    # configs = Properties()
    # prop_file=ROOT_DIR + os.sep+"resources"+os.sep+"property_files" +os.sep+ env + ".properties"
    # print(prop_file)
    # with open(prop_file, 'rb') as read_prop:
    #     configs.load(read_prop)

    @classmethod
    @keyword
    def get_env(self):
        return property_file.env
    
    
    # @keyword
    # def get_b360_api_base_url(cls):
    #     b360_api_base_url=  property_file.configs.get('engineer.ai.builder360.baseUrl').data
    #     print("****** b360_api_base_url =",b360_api_base_url)
    #     return b360_api_base_url
    
    # @classmethod
    # @keyword
    # def get_b360_username(cls):
    #     username=property_file.configs.get('engineer.ai.b360.username').data
    #     return username
    #
    # @classmethod
    # @keyword
    # def get_b360_password(cls):
    #     #b360_password = os.environ.get('LOGIN_PASSWD', "NULL")
    #     b360_password = property_file.configs.get('engineer.ai.b360.password').data
    #     print('*****b360_password=' + b360_password)
    #     return b360_password


    # @keyword
    # def get_360_project_id(cls):
    #     b360_project_id = property_file.configs.get('engineer.ai.b360.project_id').data
    #     print('******b360 project id = '+b360_project_id)
    #     return b360_project_id
    #
    # @keyword
    # def get_360_todo_assignee_id(cls):
    #     b360_assignee_id = property_file.configs.get('engineer.ai.b360.assignee_id').data
    #     print('******b360 assignee id = ' + b360_assignee_id)
    #     return b360_assignee_id
    #
    # @keyword
    # def get_trackerboard_id(cls):
    #     b360_trackerboard_id = property_file.configs.get('engineer.ai.b360.project_id.trackerboard_id').data
    #     return b360_trackerboard_id

    @keyword
    def get_project_id_for_cost_update(cls):
        b360_project_id_for_cost_update = property_file.configs.get('engineer.ai.b360.project_id.cost_update').data
        return b360_project_id_for_cost_update
    
    @classmethod
    @keyword
    def get_root_folder(cls):
        root_dir = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
        return root_dir

    @classmethod
    @keyword
    def get_pb_api_base_url(cls):
        pb_api_base_url = property_file.configs.get('engineer.ai.pb.baseUrl').data
        # print("studio_api_base_url=" + studio_api_base_url)
        return pb_api_base_url


    @classmethod
    @keyword
    def get_pb_authToken(cls):
        pb_api_authToken = property_file.configs.get('engineer.ai.pb.token').data
        # print("studio_api_base_url=" + studio_api_base_url)
        return pb_api_authToken.strip()
    
    @classmethod
    @keyword
    def get_bmeet_api_base_url(cls):
        bmeet_api_base_url = property_file.configs.get('engineer.ai.bmeet.baseUrl').data
        # print("studio_api_base_url=" + studio_api_base_url)
        return bmeet_api_base_url
    
    @classmethod
    @keyword
    def get_bmeet_authToken(cls):
        bmeet_api_authToken = property_file.configs.get('engineer.ai.bmeet.token').data
        # print("studio_api_base_url=" + studio_api_base_url)
        return bmeet_api_authToken.strip()

    @classmethod
    @keyword
    def get_env(self):
        return property_file.env
    
    @classmethod
    @keyword
    def get_sf_authentication_api_base_url(cls):
        sf_auth_base_url = property_file.configs.get('engineer.ai.sf.auth.baseUrl').data
        return sf_auth_base_url
    
    @classmethod
    @keyword
    def get_sf_authentication_api_form_data(cls):
        global formDataDict
        sf_auth_username = property_file.configs.get('engineer.ai.sf.auth.username').data
        sf_auth_password = property_file.configs.get('engineer.ai.sf.auth.password').data
        sf_auth_grant_type = property_file.configs.get('engineer.ai.sf.auth.grant_type').data
        sf_auth_client_id = property_file.configs.get('engineer.ai.sf.auth.client_id').data
        sf_auth_client_secret = property_file.configs.get('engineer.ai.sf.auth.client_secret').data
        formDataDict = {
                    "username": sf_auth_username,
                    "password": sf_auth_password,
                    "grant_type": sf_auth_grant_type,
                    "client_id": sf_auth_client_id,
                    "client_secret":sf_auth_client_secret
                    }
        return formDataDict