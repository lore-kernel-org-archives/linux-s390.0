Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344489;
	b=AoKkY1HpcUOyzmJajjiDP7npenBygB1NLzYHMQjSES0Osvhybsxn1sHVFQhZQFuIvYQx
	 MxYNBMlJKsXdMWJX2ukiUiY8r6/UwYm1QutxBCnZaxqo9WofcMEjsOARBIqRpvRMqehda
	 Jlc6lgQl2q5aaA4oHUBMyERsr/XqjdlPAbNPrC/Ib6BS6vYBgrhyO9600QzSMzgp97Bkj
	 8ry0v/vginpFwGETmJc4kGn/ImP4NcaOE5X65Z1aHayNcE8jbl2OWXeW+ZRY8kObjvqSS
	 llkMi3SsBViFw6U7JIhTghGZKlUVhI+EhfJB69teNt4ZdXRvdGW66yj868Vn4xDiD4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2VpuNDa11/X6t2jmwU11mh9ujjDDUvNrhe3otwcdu+k=;
	b=ofTUSs86HnLRBDysb3T6wiZ8R52i1jk6JR/mZtICX/UqUsuUDRjMJIaywapRXzQ410FM
	 CUbZv+5todrFC//B7wQJVgXiADZj1M+dwB8fOol8/4l/wLCqac0cFwwU1/I7Jy4/+Ys+c
	 g9iO49EL86D/IskzYbOxV4HqjF4sIZTMi1wLG7uMyc8/PFkwDx4S8WjRf01NSOGSfkFho
	 MRb/wLgCYd/sNthY02sBlf+HTpH7c5V4rjsYKsrrxupBt4bv2PYQ7YXcP73CR7rxLeZgf
	 U/y/RrxmGmq4YzOuNVkjIAQkM3P+Z8ZsIVPcJiL/mBXVsgRgQtDd/WEA83hOe7rECfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="hJL5j1/s";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28980606A31D;
	Tue, 15 Dec 2026 14:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28980606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hJL5j1/s
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0SoF665186;
	Tue, 15 Dec 2026 14:21:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=2VpuND
	a11/X6t2jmwU11mh9ujjDDUvNrhe3otwcdu+k=; b=hJL5j1/sOiCRuNf6C1qa2l
	pZtlcYGul3+33o7UGjO4+9rckyaI2ocQ7N++ns90Sz74sMM6bSD3+ood03pG0IAh
	RIXqA7kI/wKjj3Sj3QiwXgj0Yowl5V5nOD1gy5MS3JPcMvK2iqn9zlD9kuSp2ndT
	FZLAWWJL0XbQ0ra377bfavre0QYTBmJJ6EimPams6WPq/+mpC7PaVnyJrn9isZMi
	96aaTgFiSC1fWXHLAx1217KmqYB0B0sGOQuW4uFH7QpA3IATHpCO6POOP1g05T56
	2xUsdd+byKWdR7PiNPkI8CRce9TaLWygSYE1GeceFxNCBlXCbltew2HsJjlh32NA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmf64y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:27 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4Px41379093;
	Tue, 15 Dec 2026 14:21:27 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtghj7t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:27 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFELP7D50004386
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 14:21:26 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8328C58052;
	Tue, 15 Dec 2026 14:21:25 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C324858056;
	Tue, 15 Dec 2026 14:21:23 +0000 (GMT)
Received: from [9.61.55.191] (unknown [9.61.55.191])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 14:21:23 +0000 (GMT)
Message-ID: <419985c6-ae38-4c20-925a-51164873852d@linux.ibm.com>
Date: Tue, 15 Dec 2026 08:31:40 -0500
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/7] s390/vfio-ap: Prevent passing unreset queues
To: Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, akrowiak@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-2-jjherne@linux.ibm.com>
 <05bfc2fe-8387-4a95-9f57-5b5811dcf8b8@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <05bfc2fe-8387-4a95-9f57-5b5811dcf8b8@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b214ce8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=MV2-2grIqU1z60-q8yEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ircakre1GiHIUWh4Ygoc4fIzC5pcuKWr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2UzFlWCs7cig
 YRH91GM39zoiSaR5SgCBR7+PWlhza0dnCnrRhxbclcvCaHd9dzgWmxnQRkMjX/YXgQ3UAlg4Q4k
 Z60a0SwxvPud1Ufix7vYPw/eOyxFmVY=
X-Proofpoint-GUID: ircakre1GiHIUWh4Ygoc4fIzC5pcuKWr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX4IkRjiyyXzvo
 7zDge4yZDkybISme4vOH8ihixyRSgQUxSGDtHFf/69kKr3CK8bLuTOF6up1U8UQTUG7vJjmV/iW
 08STY2+WotH8B4Oy2DIh8PPh3xCQpjQbE9vq3KmIKuL9ijINIUUVs4QNiW/6GusaNaCnEg44C1a
 E4gbGXXMwy27LC67IQeDT3UgC0+mQmF9EnaspgjzpB1ZEAa1WTIECfMCWRbnlNky2+g5g9UDFDo
 uqsK9YhjwL50h/pfnjANtqCYcUmslS6vw3NpnjDJU11lZSHc3wvne4RS29MuSF9Gak+tlrYEnFX
 56Qd0rmeCg+YohxfK5hZZOCROA9e1PvPJ1r8bMVApe78dfAc2kkQubZ9nBYbwW4SBqMvmPynu0a
 77XCXewaVKmsyjSAr1CFHB2jPIpmLTSHjExsUdm2GfKT6NgrMrYLjFKVLdR2fNtt8iWlyvYmuz1
 OvH0yBeUSUHAWwXzDLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055



On 12/15/26 6:43 AM, Christian Borntraeger wrote:
> 
> 
> Am 11.12.26 um 19:39 schrieb Jason J. Herne:
>> vfio_ap_mdev_reset_queues() and _queue_passable() use q->reset_status
>> to decide whether a queue was reset and may be passed to a guest.
>> apq_reset_check() can leave the status from the initial ZAPQ (usually
>> AP_RESPONSE_NORMAL) in place when the reset is not confirmed, so an
>> unreset queue looks reset. Fix the cases where this happens:
>>
>>   - TAPQ returns an invalid response code (-EIO), or
>>     AP_RESPONSE_Q_NOT_AVAIL (-ENODEV, e.g. ZAPQ rc 00 then TAPQ rc 01):
>>     the worker returns without saving the TAPQ status. Save it. In the
>>     -EIO case the AQIC resources are still intentionally leaked, since
>>     it is unknown whether the queue can still write to the NIB. Not
>>     saving the status on -EIO predates the DECONFIGURED and
>>     CHECKSTOPPED handling below. Q_NOT_AVAIL was an -EIO case until
>>     it was given its own -ENODEV return, which also did not save the
>>     status.
>>
>>   - AP_RESPONSE_DECONFIGURED and AP_RESPONSE_CHECKSTOPPED are treated
>>     as success by apq_status_check(), but neither confirms a zeroize:
>>     all status bits are zero for these codes and a checkstop resets the
>>     queue rather than zeroizing it. Return -ENODEV for them so the
>>     worker frees the AQIC resources (the queue can no longer write to
>>     the NIB) and saves the status.
>>
>> Make _queue_passable() accept only AP_RESPONSE_NORMAL, so deconfigured
>> and checkstopped queues are no longer passed to a guest. This drops
>> the policy of passing such queues through, introduced by commit
>> a681226c675c. This change is meant to avoid possible data leaks.
>>
>> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for 
>> queue reset to complete")
>> Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on 
>> queue reset operation")
>> Fixes: 65e05ec252a9 ("s390/vfio-ap: fix KVM GISC and page leak when 
>> queue removed from host config")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
> 
> 
> With this patch a queue whose last reset returned DECONFIGURED or 
> CHECKSTOPPED is
> no longer passable, so if that reset happened while the adapter was 
> configured off
> or checkstopped (e.g. during a guest reboot), will the adapter come back 
> to the
> running guest once it is configured on or recovers, or does it stay 
> filtered until
> the next successful reset plus a re-filter, i.e. in practice until the 
> guest is
> restarted?

It stays filtered. The AP bus does not notify its drivers for every 
possible state change of an adapter, making a perfect solution not 
possible without changes to the AB bus. This is the best we can do for now.

> In any case this is likely still the right change for data security 
> reasons.

I agree.

> Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
> 
> 
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c | 27 +++++++++++++++++++++++----
>>   1 file changed, 23 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/ 
>> vfio_ap_ops.c
>> index 373ce574c431..10430b9446db 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -694,8 +694,6 @@ static bool _queue_passable(struct vfio_ap_queue *q)
>>       switch (q->reset_status.response_code) {
>>       case AP_RESPONSE_NORMAL:
>> -    case AP_RESPONSE_DECONFIGURED:
>> -    case AP_RESPONSE_CHECKSTOPPED:
>>           return true;
>>       default:
>>           return false;
>> @@ -1927,9 +1925,20 @@ static int apq_status_check(int apqn, struct 
>> ap_queue_status *status)
>>   {
>>       switch (status->response_code) {
>>       case AP_RESPONSE_NORMAL:
>> +        /* TAPQ => AP_RESPONSE_NORMAL means reset/zero complete. */
>> +        return 0;
>>       case AP_RESPONSE_DECONFIGURED:
>>       case AP_RESPONSE_CHECKSTOPPED:
>> -        return 0;
>> +        /*
>> +         * The queue is non-operational: interrupts are not possible so
>> +         * AQIC resources can be safely freed. However, zeroization
>> +         * cannot be confirmed because all status bits are zeroed when
>> +         * these response codes are returned. There is no way to
>> +         * distinguish a zeroized queue from one that has not been
>> +         * zeroized. Return -ENODEV to signal that AQIC resources should
>> +         * be freed but that zeroization has not been confirmed.
>> +         */
>> +        return -ENODEV;
>>       case AP_RESPONSE_RESET_IN_PROGRESS:
>>       case AP_RESPONSE_BUSY:
>>           return -EBUSY;
>> @@ -1969,9 +1978,19 @@ static void apq_reset_check(struct work_struct 
>> *reset_work)
>>           elapsed += AP_RESET_INTERVAL;
>>           status = ap_tapq(q->apqn, NULL);
>>           ret = apq_status_check(q->apqn, &status);
>> -        if (ret == -EIO)
>> +        if (ret == -EIO) {
>> +            /*
>> +             * Invalid TAPQ response code. It is unknown whether the
>> +             * queue can still write to the NIB, so leak the AQIC
>> +             * resources rather than let the NIB page be reused.
>> +             * Record the status so the queue is not passable.
>> +             */
>> +            memcpy(&q->reset_status, &status, sizeof(status));
>>               return;
>> +        }
>>           if (ret == -ENODEV) {
>> +            /* Record the status so the queue is not passable. */
>> +            memcpy(&q->reset_status, &status, sizeof(status));
>>               vfio_ap_free_aqic_resources(q);
>>               return;
>>           }
> 

