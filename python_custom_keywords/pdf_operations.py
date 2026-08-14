import io
import json
import os
import re
from urllib.request import Request, urlopen
from robot.api.deco import keyword
from PyPDF2 import PdfReader
from datetime import datetime 
from datetime import timedelta 
from datetime import date
from num2words import num2words 

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
env = os.environ.get('ENV', 'stage')

billed_to = {'INR':12,'USD':10,'GBP':15,'AED':12}
invoice_date = {'INR':22,'USD':19,'GBP':23,'AED':20}
invoice_number = {'INR':24,'USD':21,'GBP':25,'AED':22,'SGD':13}
mail = {'INR':21,'USD':18,'GBP':22,'AED':19}
description = {'INR':28,'USD':25,'GBP':29,'AED':26}
amt = {'INR':29,'USD':26,'GBP':30,'AED':27}
addr1 = {'INR':1,'USD':1}
addr2 = {'INR':2,'USD':2}
addr3 = {'INR':3,'USD':3}
addr4 = {'INR':4,'USD':4}
addr5 = {'INR':5,'USD':5}
addr6 = {'INR':6,'USD':6}
#### For INR #######
gst = {'INR':7}
pan = {'INR':8}
cin = {'INR':9}
pos = {'INR':16}
acc_type = {'INR':42}
branch_code = {'INR':44}
ifsc = {'INR':45}
bill_to_pan = {'INR':17}
#################
vat = {'INR':18,'USD':7}
studio1unitprice = {'INR':31,'USD':28}
tax = {'INR':33,'USD':30}
total = {'INR':34,'USD':31}
amt_in_words = {'INR':36,'USD':33}
company = {'INR':39,'USD':36}
bank = {'INR':40,'USD':39}
acc_number = {'INR':41,'USD':37}
swift = {'INR':46,'USD':38}
branch_address = {'INR':43,'USD':40}
domestic_payment_acc_no = {'USD':43}
ach = {'USD':45}
wire = {'USD':44}
note = {'INR':47,'USD':46}
amt_word_find ={'INR':'Five','USD':'Four'}
get_vat_index = {'INR':'27','USD':'47'}
get_branch_address_index = {'INR':'S','USD':'P'}
currency_decimal_part = {'INR':'Paise','USD':'Cent'}
currency_names = {
    'INR': 'Rupees',
    'USD': 'US Dollar',
    'QAR': 'Qatari Riyals',
    'SGD': 'Singapore Dollars',
    'AED': 'Emirati Dirhams'
}
currency_lang= {'INR':'en_IN','USD':'en_US'}
currencies = ['₹']
space_chars = ['\n', ' ', '']
forbidden_chars = currencies + space_chars

@keyword
def get_pdf_from_url(url, card_type='standart'):
    pdf_file = get_remote_pdf_to_io(url)
    return parse_pdf(pdf_file, card_type)

@keyword
def get_pdf_from_url_nayaos_invoice(url, currency, card_type='standart'):
    pdf_file = get_remote_pdf_to_io(url)
    return parse_pdf_nayaos_invoice(pdf_file, currency, card_type)

@keyword
def get_rcm_from_url_nayaos_invoice(url):
    pdf_file = get_remote_pdf_to_io(url)
    raw_columns = pdf_to_raw_text(pdf_file)
    rcm = raw_columns[1] + raw_columns[2]
    return rcm.strip()

@keyword
def get_invoice_number_from_pdf(url):
    pdf_file = get_remote_pdf_to_io(url)
    raw_columns = pdf_to_raw_text(pdf_file)
    invoice_index = get_index_from_pdf(raw_columns,'Invoice Number')
    invoice_no = raw_columns[invoice_index]
    return  invoice_no.strip()

@keyword
def convert_amount_to_words(amount, currency):
    # Split the amount into integer and decimal parts
    integer_part, decimal_part = str(amount).split('.')
    if len(decimal_part) > 2:
        # Keep only the first two letters
        decimal_part = decimal_part[:2]
    
    # Convert integer part to words and remove , AND
    integer_words = num2words(int(integer_part),lang='en_IN')
    integer_words = integer_words.title()
    integer_words = re.sub(r',|\bAnd\b', "", integer_words)
    integer_words = re.sub(r'\s+', ' ', integer_words)
    # Convert decimal part to words if it exists
    decimal_words = ''
    if decimal_part:
        decimal_words = ' and ' + num2words(int(decimal_part)) + " "+currency_decimal_part[currency]
    
    decimal_words = decimal_words.title()

    # Combine integer and decimal parts with currency name
    return f"{integer_words} {currency_names[currency]}{decimal_words}"

@keyword
def limit_to_one_decimal(num):
    return float("{0:.1f}".format(num))

def get_index_from_pdf(list,field_name):
    for index,item in enumerate(list):
        if field_name in item:
            return index+1
    return 0

def list_index(list):
    for index,item in enumerate(list):
        print(f"{index}={item}")


def add_days_to_date(no_of_days,due_date):
    date_object = datetime.strptime(due_date, '%d-%b-%Y').date()
    return str(date_object + timedelta(days=no_of_days))

def get_remote_pdf_to_io(url):
    remote_file = urlopen(Request(url)).read()
    memory_file = io.BytesIO(remote_file)
    pdf_file = PdfReader(memory_file)
    return pdf_file

def get_index_of_pdf_columns(url):
    pdf_file = get_remote_pdf_to_io(url)
    raw_columns = pdf_to_raw_text(pdf_file)
    list_index(raw_columns)

def parse_pdf_nayaos_invoice(pdf_file, currency, card_type='standart'):
    raw_columns = pdf_to_raw_text(pdf_file)
    pdf_data = dict()
    pdf_data['address'] = raw_columns[addr1[currency]] + raw_columns[addr2[currency]] +raw_columns[addr3[currency]] + raw_columns[addr4[currency]] + raw_columns[addr5[currency]]+ raw_columns[addr6[currency]]
    pdf_data['billed_to'] = raw_columns[billed_to[currency]]
    pdf_data['invoice_date'] = raw_columns[invoice_date[currency]]
    pdf_data['invoice_number'] = raw_columns[invoice_number[currency]]
    due_date = add_days_to_date(30,raw_columns[invoice_date[currency]])
    pdf_data['due_date'] = due_date
    pdf_data['contact_person'] = raw_columns[billed_to[currency]]
    email = raw_columns[mail[currency]]
    email_index = email.find('Invoice')
    email =  email[0:email_index]
    pdf_data['email'] = email
    desc = raw_columns[description[currency]]
    desc_amount = raw_columns[amt[currency]]
    desc_amount = desc_amount.split()
    studiounitprice = raw_columns[studio1unitprice[currency]]
    studiounitprice = studiounitprice.split()
    tax_index = raw_columns[tax[currency]].find('%')
    pdf_data['tax_text'] = raw_columns[tax[currency]][:tax_index+1].strip()
    tax_val = raw_columns[tax[currency]][tax_index+1:].strip()
    pdf_data['tax'] = int(float(re.sub(r"[^0-9.]", "",tax_val)))
    total_amt = float(re.sub(r"[^0-9.]", "",raw_columns[total[currency]]))
    pdf_data['total'] = float("{0:.1f}".format(total_amt))
    total_amt_words_index = raw_columns[amt_in_words[currency]].find(amt_word_find[currency])
    amount_in_words = raw_columns[amt_in_words[currency]][total_amt_words_index:] + raw_columns[amt_in_words[currency]+1]
    pdf_data['amt_in_words'] = amount_in_words
    vat_index = raw_columns[vat[currency]].find(get_vat_index[currency])
    pdf_data['vat'] = raw_columns[vat[currency]][vat_index:]
    pdf_data['company'] = raw_columns[company[currency]].strip()
    pdf_data['bank'] = raw_columns[bank[currency]]
    pdf_data['acc_number'] = raw_columns[acc_number[currency]]
    pdf_data['swift'] = raw_columns[swift[currency]]
    note_val_index = raw_columns[note[currency]].find('Any')
    note_val_next_index = note[currency] + 1
    full_note = raw_columns[note[currency]][note_val_index:] + raw_columns[note_val_next_index]
    pdf_data['note'] = full_note.strip()

    if currency == "INR":
        b_t_p = raw_columns[bill_to_pan[currency]].find('GH')
        pdf_data['bill_to_pan'] = raw_columns[bill_to_pan[currency]][b_t_p:]
        gst_index = raw_columns[gst[currency]].find('06A')
        pdf_data['pan'] = raw_columns[pan[currency]]
        pdf_data['gst'] = raw_columns[gst[currency]][gst_index:].strip()
        supply = raw_columns[pos[currency]].strip()
        pdf_data['pos'] = supply
        pdf_data['cin'] = raw_columns[cin[currency]]
        pdf_data['branch_code'] = raw_columns[branch_code[currency]]
        branch_addr_index = raw_columns[branch_address[currency]].find(get_branch_address_index[currency])
        pdf_data['branch_address'] = raw_columns[branch_address[currency]][branch_addr_index:]
        pdf_data['ifsc'] = raw_columns[ifsc[currency]]
        pdf_data['acc_type'] = raw_columns[acc_type[currency]]
        bcard_name = desc_amount[0][:-6]
        hsn =desc_amount[0][-6:].strip()
        hsn = int(hsn)
        pdf_data['hsn'] = hsn
        pdf_data['description'] = desc + bcard_name
        pdf_data['project_id'] = desc_amount[1]
        pdf_data['quantity'] = desc_amount[2]
        unit_amount = int(float(re.sub(r"[^0-9.]", "",desc_amount[3])))
        studiounitprice = int(float(re.sub(r"[^0-9.]", "",studiounitprice[3])))
        pdf_data['studiounitprice'] = studiounitprice
        pdf_data['unit_amount'] = unit_amount
        amount = int(float(re.sub(r"[^0-9.]", "",desc_amount[4])))
        pdf_data['amount'] = amount
    elif currency == "USD":
        branch_addr_index = raw_columns[branch_address[currency]].find(get_branch_address_index[currency])
        branch = raw_columns[branch_address[currency]][branch_addr_index:] + " " +raw_columns[branch_address[currency]+1]
        pdf_data['branch_address'] = branch.strip()
        pdf_data['domestic_payments_ac_no'] = raw_columns[domestic_payment_acc_no[currency]]
        pdf_data['ach'] = raw_columns[ach[currency]].strip()
        pdf_data['wire'] = raw_columns[wire[currency]].strip()
        bcard_name = desc_amount[0][:-7]
        pdf_data['description'] = desc + bcard_name
        pdf_data['project_id'] = desc_amount[0][-7:]
        pdf_data['quantity'] = desc_amount[1]
        unit_amount = int(float(re.sub(r"[^0-9.]", "",desc_amount[2])))
        studiounitprice = int(float(re.sub(r"[^0-9.]", "",studiounitprice[2])))
        pdf_data['studiounitprice'] = studiounitprice
        pdf_data['unit_amount'] = unit_amount
        amount = int(float(re.sub(r"[^0-9.]", "",desc_amount[3])))
        pdf_data['amount'] = amount
    return pdf_data
    

def parse_pdf(pdf_file, card_type='standart'):
    raw_columns = pdf_to_raw_text(pdf_file)

    pdf_data = dict()
    pdf_data['card_name'] = raw_columns[2]
    pdf_data['features_count'] = int(
        raw_columns[raw_columns.index("FEATURES") + 1])

    if card_type != 'freemium':
        pdf_data['total_cost_excluded_numeric'] = float(
            raw_columns[raw_columns.index("TOTAL COST (GST EXCLUDED)") + 2].replace(',', ''))
        pdf_data['total_cost_excluded'] = raw_columns[raw_columns.index("TOTAL COST (GST EXCLUDED)") + 1] + str(
            pdf_data['total_cost_excluded_numeric'])

    pdf_data['template'] = find_filled_respective_line(
        raw_columns, "AN APP LIKE")
    pdf_data['phase_count'] = raw_columns.count('DEVELOPMENT SPEED')
    pdf_data['speed'] = raw_columns[raw_columns.index("DEVELOPMENT SPEED") + 1]
    pdf_data['package'] = raw_columns[raw_columns.index("PACKAGE") + 1]

    if "PLATFORMS" in raw_columns:
        platforms_start_index = raw_columns.index("PLATFORMS") + 1
    elif "PLATFORM" in raw_columns:
        platforms_start_index = raw_columns.index("PLATFORM") + 1
    platforms = list()
    while raw_columns[platforms_start_index] != 'DEVELOPMENT SPEED':
        platforms.append(raw_columns[platforms_start_index])
        platforms_start_index = platforms_start_index + 1
    pdf_data['platforms'] = platforms
    
    if 'MONTHS' in raw_columns:
        pdf_data['months'] = int(raw_columns[raw_columns.index("MONTHS") + 1])

    pdf_data['contact_us_phone(in)'] = raw_columns[raw_columns.index(
        "PHONE (IN)") + 1]
    pdf_data['contact_us_phone(uk)'] = raw_columns[raw_columns.index(
        "PHONE (UK)") + 1]
    pdf_data['contact_us_phone(us)'] = raw_columns[raw_columns.index(
        "PHONE (US)") + 1]
    pdf_data['contact_us_email'] = raw_columns[raw_columns.index("EMAIL") + 1]

    return pdf_data


def pdf_to_raw_text(pdf_file):
    pages = list()
    raw_text = ''
    for page in range(len(pdf_file.pages)):
        page_object = pdf_file.pages[page]
        page_text = page_object.extract_text()
        pages.append(page_text)
        raw_text = raw_text + page_text
    raw_columns = raw_text.split('\n')
    return raw_columns


def find_filled_respective_line(columns, initial_keyword):
    cursor = columns.index(initial_keyword)
    i = 1
    while True:
        if columns[cursor + i] not in space_chars:
            return columns[cursor + i]
        i = i + 1


def get_feature_list_paid(columns):
    occurrences = list()
    features = list()

    for i in range(len(columns)):
        if "TOTAL COST" == columns[i]:
            occurrences.append(i)

    for i in range(len(occurrences)):
        for j in reversed(range(6)):
            current_line = columns[occurrences[i] - j]
            if not current_line[0].isnumeric() and current_line[0] not in forbidden_chars:
                features.append(columns[occurrences[i] - j])
                break
    return features


def get_feature_list_unpaid(columns):
    start_index = [idx for idx, s in enumerate(columns) if 'Features ' in s][0]
    end_index = [idx for idx, s in enumerate(columns) if 'Team' in s][-1]

    features = [columns[start_index:end_index][4] + ' ' + columns[start_index:end_index][5],
                columns[start_index:end_index][11]]  # TODO
    return features


def get_expected_pdf_contents():
    json_file = '{0}{1}resources{1}json{1}expected_pdf_contents_{2}.json'.format(
        ROOT_DIR, os.sep, env)
    with open(json_file, encoding='utf_8_sig') as f:
        pdf_contents = json.loads(f.read())
    return pdf_contents
