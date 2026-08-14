import requests
import fitz
import io
from robot.api.deco import keyword, library
import os
import re
from datetime import datetime
from robot.libraries.BuiltIn import BuiltIn

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
env = os.environ.get('ENV', 'stage')

currencies = ['₹']
space_chars = ['\n', ' ', '']
forbidden_chars = currencies + space_chars
"""
author: Chandan Mishra
build card pdf handling code is written here
"""


@library
class s4_pdf_operations:
    @keyword
    def extract_number_amount_from_text_for_pdf(self, text):
        amount = re.sub(r"[^0-9.]", "", text)
        if amount == "":
            return 0
        elif amount.startswith('.'):
            amount = amount[1:]
            return amount
        else:
            amount = str(amount)
            return amount

    @keyword
    def get_build_card_details_from_pdf(self, pdf_url, is_default=True, is_pp=False, is_tm=False, is_marketplace=False,
                                        is_idea_summary=False):
        build_card_dictionary = {}
        pdf_pages_list = []
        request = requests.get(pdf_url)
        filestream = io.BytesIO(request.content)
        with fitz.open(stream=filestream, filetype="pdf") as doc:
            for page in doc:
                pdf_pages_list.append(page.get_text())

        # page 1
        page1_list = pdf_pages_list[0].split('\n')
        card_name = str(page1_list[page1_list.index('Buildcard®') + 1]).strip()
        page1_indexing = page1_list.index('Overview and cost') + 1
        current_date = str(datetime.today().strftime('%d-%b-%Y')).upper()
        revision_date = str(page1_list[page1_list.index('Buildcard®') + 2]).split(':')[1].strip()
        if is_idea_summary:
            idea_summary_text = str(page1_list[page1_list.index('Buildcard®') + 3]).split()
            assert 'dating' in str(idea_summary_text), "idea summary text is missing"

        # page1 common validation
        if is_idea_summary:
            assert str(card_name).lower().startswith('love'), "project name is wrong"
        else:
            assert str(card_name).startswith('test99'), "project name is wrong"
        assert str(page1_list[page1_indexing]) in page1_list, "page index is missing"
        assert str(page1_list[page1_list.index('Buildcard®') + 2]) in page1_list, "Buildcard branding is missing"
        assert revision_date == current_date, "revision date is wrong"
        build_card_dictionary["project_name"] = card_name

        # page2
        summary_list = pdf_pages_list[1].split('\n')
        package_index = summary_list.index('PACKAGES') + 1
        duration_index = summary_list.index('INDICATIVE DURATION') + 1
        features_index = summary_list.index('FEATURES') + 1
        total_cost_index = summary_list.index('TOTAL COST (GST INCLUDED)') + 1
        total_cost_index = summary_list.index('TOTAL COST (GST INCLUDED)') + 1
        if is_idea_summary:
            idea_summary_index = summary_list.index('IDEA SUMMARY') + 1
            build_card_dictionary["idea_summary_text"] = summary_list[
                idea_summary_index], "idea_summary section is not present"
            assert 'An app for dating' in str(pdf_pages_list), "idea_summary text is missing"

        if is_marketplace:
            mp_index = summary_list.index('TOTAL COST (GST INCLUDED)') + 3
            build_card_dictionary["mp_price"] = self.extract_number_amount_from_text_for_pdf(
                summary_list[mp_index]), "mp price section is not present"
            assert 'Marketplace Service' in str(pdf_pages_list), "marketplace text is missing"

        build_card_dictionary["care_package"] = summary_list[package_index]
        build_card_dictionary["duration"] = int(
            self.extract_number_amount_from_text_for_pdf(summary_list[duration_index]))
        build_card_dictionary["feature_count"] = int(
            self.extract_number_amount_from_text_for_pdf(summary_list[features_index]))
        build_card_dictionary["price"] = self.extract_number_amount_from_text_for_pdf(summary_list[total_cost_index])

        # page3
        template_name = pdf_pages_list[2].split('\n')[2]
        assert 'Go to Builder Now' in pdf_pages_list[2], "builder now link is missing"
        build_card_dictionary["template_name"] = str(template_name).strip()

        # page4
        journey_count = pdf_pages_list[3].split('\n')[0]
        build_card_dictionary["journey_count"] = self.extract_number_amount_from_text_for_pdf(
            str(journey_count).strip())

        # page n-1

        # default details
        if is_default:
            phases_list = pdf_pages_list[len(pdf_pages_list) - 2].split('\n')
            assert 'Our apps are designed for the last 3 major' in str(
                phases_list), "PLATFORMS YOUR APP WILL BE TESTED ON text is missing"
            speed_index = phases_list.index('SPEED') + 1
            build_card_dictionary["speed"] = phases_list[speed_index]

            if is_tm:
                platform_index = phases_list.index('PLATFORM') + 1
                assert phases_list[platform_index] == 'Web', "platform is coming wrong"
                assert phases_list[speed_index] == 'Standard', "Speed is coming wrong"
            elif is_pp:
                platform_index = phases_list.index('PLATFORM') + 1
                assert phases_list[platform_index] == 'Android phone', "platform is coming wrong"
                assert phases_list[speed_index] == 'Relaxed', "Speed is coming wrong"
            else:
                care_index = summary_list.index('TOTAL COST (GST INCLUDED)') + 2
                cloud_index = summary_list.index('TOTAL COST (GST INCLUDED)') + 3
                assert len(summary_list[care_index]) > 30, "care section is not present"
                assert len(summary_list[cloud_index]) > 30, "cloud section is not present"

                platform_index = phases_list.index('PLATFORM') + 1
                assert phases_list[platform_index] == 'Android phone', "platform is coming wrong"
                assert phases_list[speed_index] == 'Relaxed', "Speed is coming wrong"

            build_card_dictionary["platforms"] = phases_list[platform_index]
        else:
            care_index = summary_list.index('TOTAL COST (GST INCLUDED)') + 2
            cloud_index = summary_list.index('TOTAL COST (GST INCLUDED)') + 3
            assert len(summary_list[care_index]) > 30, "care section is not present"
            assert len(summary_list[cloud_index]) > 30, "cloud section is not present"
            phases_list = pdf_pages_list[len(pdf_pages_list) - 3].split('\n')
            speed_index = phases_list.index('SPEED') + 1
            build_card_dictionary["speed"] = phases_list[speed_index]
            platform_index = phases_list.index('PLATFORMS') + 1
            natasha_index = summary_list.index('NATASHA PLATFORM COST (INCLUDED IN THE BUILDCARD TOTAL)') + 1
            assert phases_list[speed_index] == 'Speedy', "Speed is coming wrong"
            assert phases_list[platform_index] == 'Android phone, iOS, Web, macOS,', "Platform List is coming wrong"
            build_card_dictionary["natasha_price"] = self.extract_number_amount_from_text_for_pdf(
                str(summary_list[natasha_index]))
            custom_phase_name = BuiltIn().get_variable_value("${phase_name}")
            assert custom_phase_name in str(phases_list), "custom phase name is not coming"

        # page n, common assertions

        contact_list = pdf_pages_list[len(pdf_pages_list) - 1].split('\n')
        website_index = contact_list.index('BOOK A DEMO / SCHEDULE SPEC CALL') + 1
        india_phone_index = contact_list.index('PHONE (IN)') + 1
        uk_phone_index = contact_list.index('PHONE (UK)') + 1
        us_phone_index = contact_list.index('PHONE (US)') + 1
        email_phone_index = contact_list.index('EMAIL') + 1

        assert contact_list[website_index] == 'http://beta.builder.ai', "website is coming wrong"
        assert contact_list[india_phone_index] == '+918000403026', "india phone is coming wrong"
        assert contact_list[uk_phone_index] == '+442033224371', "UK phone is coming wrong"
        assert contact_list[us_phone_index] == '+12133204525', "US phone is coming wrong"
        assert contact_list[email_phone_index] == 'sales@builder.ai', "Support Email is coming wrong"

        # build_card_dictionary["raw_text"] = str(pdf_pages_list)

        return build_card_dictionary
