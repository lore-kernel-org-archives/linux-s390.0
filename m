Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014284;
	b=VcTBWCTxmS2zxLCKTnmtudnSqYWpGW4Geqz26tO6q3XbxGm0sZNHJSakmbl7Loj4+e8v
	 Y+UH3vHhIORZiB4nXaAfh44F0gp302XN/37/LSoXRdIIPyxNoS3pS6IyCB6i/8Fw8sEUM
	 nffK81FFF2HoxpOBSmUXSml6k+1dzG13FZI/wwdkjv1lfaB1oVgItM3JR8dfBoRSKduMy
	 2QFT223cWgohLhjUT6XWea/NhDF4GvBexwMOCO9oDIcsKGTxgeYa/ZSRF3VthJtPls9c/
	 C4qtd6+zyeDfpa6U2SRd8PfL2uG7IaPyO9xk70u1o3YFdmHiLpFpcvfcWN9aS9ktafw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WWz6/tFdE3IzaQ062MraQKzbHYvOW2eFWA/0132zrMc=;
	b=CzQGUlAKbLfKkj8DxyCZaw1UvM3oTYiX4xgN8hwCgC+KwJM9FofsAn54vG32ZQBlw1Ub
	 kRgcxNPuyDIW9eHyAz4663wjhmsg20UvDYaHkynwaNx1OALFayen3D6H/qxA53WM10COH
	 JTAlfHeHhyZEhToSwkmmxzJUiPHa/I1kjrAhjZpnpG+95lAvG2H+2qxHTwJPmqmCWC2OL
	 q27EKJR0lAVZRMSVjzXZL7AUEGXmI93dpZCSinp08Al77prlRPmOIjsoEVYgMjZD25Jym
	 hB071Wq4lmRWySg4WMVvkKKvRSFkTwiBwA2nqZbSMtjfxDF5zsfph9A9pwUhnmRL4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RF9N03Xn;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F7C606A31A;
	Fri, 11 Dec 2026 18:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RF9N03Xn
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0FMw243648;
	Fri, 11 Dec 2026 18:38:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WWz6/t
	FdE3IzaQ062MraQKzbHYvOW2eFWA/0132zrMc=; b=RF9N03Xn6FOwz3OUPZczSD
	4wBsh5N6uOag9S/GHH/qY711XJbArWxbz08Qh+AR2+lLA0tGQ8PwXB1v/yMixSwS
	hlgI5GwrgGGm7J2EWP84HC4ekzKxpn1fGpt4sVV8OWcwK7H6/HOtKWchc4de+OW0
	QLzjw+B18RoszseQ49v2uP9JzdQV0IC59onl2Skal7CZWtVIbiplxSiSZECJpSxT
	KpoTidoHwHpvbJ1hAYyZPvUwi0zR9ZF2UoIIh3JYTu6poVR6xCI6HcnvEEuCQ1Rf
	n8ejbbVd66ieDIAxG9JW+0/ZvN3kHYis1uecGOb7lPf1cd8VbTu7rtWD41+L2ulQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r8mj6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:53 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4Oh22232765;
	Fri, 11 Dec 2026 18:37:52 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj6sh2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:52 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIbpqv31654558
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:37:51 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 599C158053;
	Fri, 11 Dec 2026 18:37:51 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 28FBC58043;
	Fri, 11 Dec 2026 18:37:50 +0000 (GMT)
Received: from [9.61.88.95] (unknown [9.61.88.95])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:37:50 +0000 (GMT)
Message-ID: <35b8bb25-d73d-41cc-871b-c806d309c9e5@linux.ibm.com>
Date: Fri, 11 Dec 2026 13:36:07 -0500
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
Subject: Re: [PATCH v2 5/7] s390/vfio-ap: Reject PQAP(AQIC) for queues
 filtered from the guest's APCB
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-6-jjherne@linux.ibm.com>
 <77d6a434-c18f-44ff-aed0-69a5eaf191d0@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <77d6a434-c18f-44ff-aed0-69a5eaf191d0@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: nlGYUmhOVty_oyVU9_W8HD6tc0YZZCSN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX8JWtL0up2Fb5
 629FD7cOBhXhCZyBeFDQ9c4DOnfT/33CmCgJSa/FzopfDmYAEbSW4iuHXZgh//F4yRvIq0y0wjG
 bI1wanI5kh6XdsZRBLRPF/vZtfbnse4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX2jxdgb5wnSeC
 KTbqd0qRav1JhpfuC2S4ZlSlx8mg73/PtceSvTlyWGlOg/2OWDgjXrsgwys/6rfDPTfI2bppX2b
 GYwKvAOXHOWHCUh6ng3ZWw23v7cl51jTuukEgK6uyw6YGKnelaYb2TH90dT6I5MQEvktrOQVSXD
 imh3kcmTiR0knpUWNZ2GCEcXardUbX64z1qKbHlaaTKGLfN4HjkItyiHbUtannvIU/JuSFPExu2
 Km5iwmH1q4w9wWEKh5R77HBGAZhFRoRuLXCfu0enGtVKKnmjcM2CU+Hxi1Ta4lQs6InAWcbOpAO
 eoI9eiG4iMJ9luR6awOG+qCC3cnxXq8CleaafETAf65mNfz2Sk7JIGWl4Mwz5cZwrmDHd99LJAm
 4ZQFC1zCFTercKSlROM4T346HJK8lg==
X-Proofpoint-ORIG-GUID: nlGYUmhOVty_oyVU9_W8HD6tc0YZZCSN
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1c4301 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=3aXtYLzb7K9jT30W0gMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 bulkscore=0 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110073



On 12/9/26 9:00 AM, Anthony Krowiak wrote:
> 
> 
> On 12/8/26 5:35 AM, Jason J. Herne wrote:
>> handle_pqap() looks up the target queue in the mdev's queue table but
>> does not check whether the queue is in the guest's shadow APCB. A queue
>> that has been filtered from the APCB stays in that table, so a guest
>> can still issue PQAP(AQIC) against it, pin a NIB page, register a GISC
>> and arm interrupts.
>>
>> A filtered queue is not available to the guest. Fail the request with
>> AP_RESPONSE_Q_NOT_AVAIL, as is done for a queue that is not bound to
>> the vfio_ap driver. This also ensures that a filtered queue holds no
>> AQIC resources that later paths would have to clean up.
>>
>> Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering 
>> AP resources assigned to mdev")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c | 15 ++++++++++++++-
>>   1 file changed, 14 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/ 
>> vfio_ap_ops.c
>> index aac457eb5256..0e4ed7ee88b0 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -611,7 +611,8 @@ static void vfio_ap_le_guid_to_be_uuid(guid_t 
>> *guid, unsigned long *uuid)
>>    * REG[2]: NIB
>>    *
>>    * Response.status may be set to following Response Code:
>> - * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available
>> + * - AP_RESPONSE_Q_NOT_AVAIL: if the queue is not available or is not 
>> in the
>> + *   guest's APCB
>>    * - AP_RESPONSE_DECONFIGURED: if the queue is not configured
>>    * - AP_RESPONSE_NORMAL (0) : in case of success
>>    *   Check vfio_ap_setirq() and vfio_ap_clrirq() for other possible RC.
>> @@ -670,6 +671,18 @@ static int handle_pqap(struct kvm_vcpu *vcpu)
>>           goto out_unlock;
>>       }
> 
> Just a suggestion: Maybe move the block below to just after the
> matrix_mdev = container_of... above to circumvent all of
> the code below that?
> 
> Other than that:
> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
> 

Moving the new check before `vfio_ap_mdev_get_queue()` would mean that 
if a guest issues PQAP(AQIC) for an APQN that is neither in the APCB 
_nor_ in the queue table, you'd hit the APCB path and log "not in 
guest's APCB" when the more accurate message is "not bound to the driver."

>> +    /*
>> +     * Don't allow the guest to operate on a filtered queue. Filtered 
>> means
>> +     * the guest doesn't have access to that queue.
>> +     */
>> +    if (!test_bit_inv(AP_QID_CARD(apqn), matrix_mdev- 
>> >shadow_apcb.apm) ||
>> +        !test_bit_inv(AP_QID_QUEUE(apqn), matrix_mdev- 
>> >shadow_apcb.aqm)) {
>> +        VFIO_AP_DBF_WARN("%s: Queue %02x.%04x not in the guest's 
>> APCB\n",
>> +                 __func__, AP_QID_CARD(apqn),
>> +                 AP_QID_QUEUE(apqn));
>> +        goto out_unlock;
>> +    }
>> +
>>       status = vcpu->run->s.regs.gprs[1];
>>       /* If IR bit(16) is set we enable the interrupt */
> 

