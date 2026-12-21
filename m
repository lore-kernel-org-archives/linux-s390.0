Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882780;
	b=T6AEZwWB+ugWUUk9wP2Qzz8V7qqGaHpge0gC8bn9XgzFQMegaz8NrIZK62zxlbQHJlR/
	 L9Sjs3og8cq/cOiLHKOf/4/xucD4BPDqFnA24c3mHeIcEdjvOzvDxinjnNl03ZSuOJTAT
	 jMqnq3supe8xJe6mdCUcL+xqRo84Nhf/LPw/bEDvsxLh1uH2g4TaW9yiH1w1PRfGJ0/jH
	 Kj5MtNgF3+DZyRMN1XGgP/Aube6/qpJ8CrL/XyRtlEXfQjjY76ZEe9Aiz7zsA3EmTXUpL
	 LHhZzpWi9T9fMJkae01bKfS4yqBNaivByEFLMn14chy3Iz0YfNpVWP2X+H3B4EnDddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CpxxCkIrNi0nYM4IUYiMcFLv6B9u0KVrH4LAMGoAQNo=;
	b=HbSipES/GGt4vJpAUi1jyEBGBdCrVYp0w3QccbqYptyWIgW/hQ/IJYmg0f4COBQzzF89
	 xhd5y8jolG8EXgYS7+GHnzT6GCp5mwttRNR9TR9epLof8K2M60agK+VvRIt53XuZpQqzx
	 qTy4TPIpSuJazElN1fVE7Y/hOKEHbdUOSJdq1rr/2k73G4OCDLHJ3k8EF0EEF8iOzhKkL
	 odTBDQKPTAV6kpprSZIx8QDWIslcYm0TvX6/vGbb4yFWu1RxMoUGaV/+cYuOQ2dvqYz47
	 leCC1t9t4Pi/tW3WAvkNesAIv6xOO9af5kwYqTmLEr1qBeEoszdUqQDjMxqBfGLYW5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="j/C5fyvG";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920E7606A689;
	Mon, 21 Dec 2026 19:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920E7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j/C5fyvG
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUXd8709754;
	Mon, 21 Dec 2026 19:52:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=CpxxCk
	IrNi0nYM4IUYiMcFLv6B9u0KVrH4LAMGoAQNo=; b=j/C5fyvGTtakYBSQ+8oMcr
	zX44NDDkRuBBE+UXm7hReLS0SbOZV+SUL37fH+rwsfPXZCKuCI83gIQS+Bhk++vg
	UBZUs+eAIlpNX86GMDurfY0EjvLROuVQOxmV4YcOrNAj9GX3wnuFi1gUuJifhn5d
	GdevdPC/PORTu7h8SWOyKyV8I8goEV0plWX6l4bZaIB4pyhLE5yFMoj0HLd3M0Ee
	HgbwRaDuhrs/Z1FVe8E7xXHN2PTPfeRHGHAamONqrWEB5itRt3yaL2FagjVUjvVf
	PdeuZLwPNNGkqVyWK+eWF0pMAKUt89326rdG99cZT6g+eIfeA1rc1iFU6urPDNsw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfqjdj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:52:58 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJnS7C3770516;
	Mon, 21 Dec 2026 19:52:57 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48px9e6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 19:52:57 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLJquKZ14746300
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 19:52:56 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4BA6158059;
	Mon, 21 Dec 2026 19:52:56 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0969E58043;
	Mon, 21 Dec 2026 19:52:55 +0000 (GMT)
Received: from [9.61.137.152] (unknown [9.61.137.152])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 19:52:54 +0000 (GMT)
Message-ID: <3f1e0918-5c51-43ba-8172-9ac4b439ad1a@linux.ibm.com>
Date: Mon, 21 Dec 2026 14:52:20 -0500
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
Subject: Re: [PATCH v4 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261221141358.48320-1-jjherne@linux.ibm.com>
 <20261221141358.48320-5-jjherne@linux.ibm.com>
 <a30cfd01-a5e9-43e1-a0f7-50d396434839@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <a30cfd01-a5e9-43e1-a0f7-50d396434839@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: dRpm2zM6jytR8QOk0wO0uiooIyQuZrNf
X-Proofpoint-GUID: dRpm2zM6jytR8QOk0wO0uiooIyQuZrNf
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b29839a cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VnNF1IyMAAAA:8 a=5ERwiMGa0-NGuNNN5HkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfXxX+aKz0vtLwT
 EufABYlezaB8IY2njrACs8mP907aNbA7Im6JY35/83doIaxwUCEHTtWMlbM2455AmD4x91HW5k9
 8CleK3OxZs6+hNdZsUqvuEq+4Onhwn8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NSBTYWx0ZWRfX+WCf3HFuzpkJ
 7FCZXwp7O7gkvRbv4y+kNo6PAAYWNxGy9+cM+xY/AlgVf+gBzSRpZgmF10xmOiStzazvxNzJG/7
 kBTdDdzFPxgZJcmG4y92tgiuLdVbuPnhFRlXdZCi5I0f69hTX/XUY88bhKm+mz6U+mnOEEbgnAy
 wbXuB8qviWzTE7TIlM30pAQn/9Rj6Oxchrrq6UlmOjgogUjci1wYy36xlOYsvqkLRQsZbI4GagL
 JjfNbYqTD1NopNXkfrymU/xP8gBT/oAW//sFuuHEEEPQl7seJiXq6mLbM2JXF/1xZNh5qcb8Pj6
 0F4vQShO8DMl5kUZPOKM6I5dt0FBuytJJBLI9DBpkxgXTocK93NMfmVxSlEdgQv1fiQjF6IXSGc
 L+8GE847yYtRkAhrjM1KMh37OhzTVvcUCe3LL+SgNk9HUInrJFJglRfbiQ4aKVNe+RD/BDGBydV
 CVx8BxRG0ahiszecnlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210045



On 12/21/26 12:15 PM, Anthony Krowiak wrote:
...
>> @@ -247,7 +249,7 @@ static void vfio_ap_wait_for_irqclear(int apqn)
>>           case AP_RESPONSE_NORMAL:
>>           case AP_RESPONSE_RESET_IN_PROGRESS:
>>               if (!status.irq_enabled)
>> -                return;
>> +                return true;
> 
> I don't recall whether I've mentioned this before, but when
> response code 02 (AP_RESPONSE_RESET_IN_PROGRESS) is returned,
> all fields, except the response-code field, in the AP-queue-
> status word are set to zeros. Consequently, the check for
> !status.irq_enabled will be true and vfio_ap_wait_for_irqclear()
> will return true without verifying whether interrupts have been
> disabled. Subsequently in vfio_ap_irq_disable(), the AQIC
> resources will be cleared which could cause the memory corruption
> problem you are trying to resolve here.
> 
> This is easily fixed by treating RESET_IN_PROGRESS the same as
> BUSY (fallthrough).
> 
> With this fixed:
> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
> 
> 

Good catch. Adopting fix (and R-b) for v5.

