Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014269;
	b=0wfaHNQPhboC/bqsZUA9CeVzgvnnFfZJvz6aSBf91jDMz6YZkIc5MxnwrQO2j5bXwLU0
	 6xIWjySVQg062f0sJw+m4ks8hNYGjQjCY9x05I4DJNdPE44TI5Sr9QpHkhSNemba1OJfO
	 rvXE4PSRKGzSl3TXoiBFVkT+6OxPVFjECEK+Mi0mX6YUsX8UzS4D8ooaYEn3eg9kt2xPK
	 NYSTEpVcyE9GrkJe4Qay8SY6pkzAPCvKMomDP9LUl0iG+zNQqbmsg+pFz2q8knMphgNRJ
	 DTPqAYd9l6fGPtEaicG/D0ifkHYLpojBKapD/ORYiotDR3I3kw9Jg33MyIFF9AF/+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x11R4JjKUtwQIp2wO6u62Gi0vTtLhBYgFlfGwV5c9LA=;
	b=LhfDeSVM57IczgfLfc90VnkDkKG65AkBEZLsLGxazSfOk6wet021WomcmEQF3roYs0kz
	 1lztw5z39znXagnG49JzXZ+E7MOCFR3i3Gw498d1OxC3mGpfKgHssCs+Vosm8F2gs7k7s
	 2AWkD/sbNkf2nY6oordVK6Dz4goJmUCCn2aDrh5BT7aCpRAEKMGAHweKcXPDiYGFNZLMN
	 FSmIvOdA6OVr0wtEpChZafCLN8hGQkCMRw0oYJ15Oyg38TopJkH9FqLs9wYC3w4i4q3O6
	 luUyTyQXlnxMdxPJcejuSeqtKkfGVaGdPA2KM87VQOrufnpGAykUZdpQG/on2Xanxbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=raRQVzdU;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD44606A31A;
	Fri, 11 Dec 2026 18:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=raRQVzdU
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0FnF1908157;
	Fri, 11 Dec 2026 18:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=x11R4J
	jKUtwQIp2wO6u62Gi0vTtLhBYgFlfGwV5c9LA=; b=raRQVzdUxo93yO5Pi7dkId
	HVTsHJXow7+9QkvX+qVpE6yE9XujtDIcTVpy0YjavCaCB8cPiqO0YycECLk0MjNi
	oq9lDofEtaJZbkQbwq3q2043yPiBHd+HawFVsePGxIOq9PyPD+/HErIqp7/24UXa
	PHpzwMZlE0wvSsEaqLgm7wVjqEXM5U+rKwv94rYXAWEuIw5IbJ2goD6uAcsipvhK
	dnMzBOGSo6AonW1gsQEFaxQbsFah0HVJTopSFQpR2MnOi2PH84jo22KcBLXTx5bM
	C56gp8BH76kWLBv+Y0+xRiaY7BPk89UQuqsmbZyqAyo9I6fZBuVrfn67HjggZAvA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4ghkv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:47 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4Fcq062366;
	Fri, 11 Dec 2026 18:37:46 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6m020-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 18:37:46 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBIbjhF13435534
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 18:37:45 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BBA6E58053;
	Fri, 11 Dec 2026 18:37:45 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 926385805D;
	Fri, 11 Dec 2026 18:37:44 +0000 (GMT)
Received: from [9.61.88.95] (unknown [9.61.88.95])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 18:37:44 +0000 (GMT)
Message-ID: <ccd5a27d-c133-4315-a458-02b99a0251dd@linux.ibm.com>
Date: Fri, 11 Dec 2026 13:32:41 -0500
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
Subject: Re: [PATCH v2 2/7] s390/vfio-ap: Re-filter the shadow APCB when a
 guest is attached
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-3-jjherne@linux.ibm.com>
 <34eb07f8-17ab-48b3-b1c6-ac811fca818f@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <34eb07f8-17ab-48b3-b1c6-ac811fca818f@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX3foP54/9vr0f
 xv82L7GtkVJAfIlvOzm5SOe9K12NTZ07LUgf6nkUCSSuiP0fn98SLumfTRfY2Pbq7cM5Y0Hd1rq
 J2LuD5B6rFIwzXmBGpyPRyeco0R2nFazhF4iQJRlK9bTjY2WVuJL2tupHTEVEVMj3iMMjCsG5wo
 a9Kkj7dA4igrOIux9TDCsdLdawstXhrKFitk0Sk46in297T92F6SIHQwP+3Chcnsd/E9YOgjb5K
 Lodz/wxFxBq1edmvOckNJ7mpNsBDVrIgmcVaOVspi93bUC+lEy16tIZFYhq2WUYDz4ncFjvlKeX
 kbvjYLzNXRObYkjtOZc9H7QOtQT0iLe6UFCHCMkRaKZoG7dUH5esv1d3lm8moeDbjBIbC+EwEHF
 VcNIJjlK0jYS3jZni7y5FBd+Jpn5Ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX3BxEMZ7wEX6H
 IuYV/0aJ1w9G0R9ltJB06+7J9Bw7W9RrC7v+3O2E6zUwrzAdqYG8c0QBVfdcdPH3HgY+Hjvlzzo
 FiAsBmROmuy4P6UmHqQCoEF+637Id3k=
X-Proofpoint-GUID: RpE7nKkcMHTncWemrJN1nqjOwz58h2DO
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1c42fb cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=_zktLtGPTbP3E2KA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=CbguKxbdVjdeVHy96MUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: RpE7nKkcMHTncWemrJN1nqjOwz58h2DO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 suspectscore=0 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110073



On 12/8/26 12:01 PM, Anthony Krowiak wrote:
> 
> 
> On 12/8/26 5:35 AM, Jason J. Herne wrote:
>> vfio_ap_mdev_set_kvm() pushes matrix_mdev->shadow_apcb to the guest
>> without recomputing it. The shadow APCB is only updated by
>> vfio_ap_mdev_filter_matrix(), which runs when the configuration
>> changes, not when a guest is attached. A queue whose reset was not
>> confirmed during the previous guest's teardown (reset_status is not
>> AP_RESPONSE_NORMAL) can therefore remain in shadow_apcb and be handed,
>> unreset, to the next guest that opens the mdev, breaking guest-to-guest
>> isolation.
>>
>> Re-run vfio_ap_mdev_filter_matrix() before updating the guest's APCB so
>> a queue that is not passable is never made available to the new guest.
>>
>> Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on 
>> queue reset operation")
> 
> Commit a681226c675c introduces _ap_queue_passable() which modified
> vfio_ap_mdev_filter_matrix() to allow passthrough for all queues with
> reset state normal, deconfigured, or checkstopped. This is only
> peripherally related to this patch.
> 
> I think these two Fixes tags would be more appropriate because they both
> introduce calls to set the guest's AP configuration using the
> shadow_apcb without filtering.
> 
> Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP 
> resources assigned to mdev")
> 
> Fixes: 51dc562af09d ("s390/vfio-ap: allow hot plug/unplug of AP devices 
> when assigned/unassigned")
> 
> With the above change, or if you can find even more relevant Fixes
> commits:
> 

Yep, your tags are a better fit. Adopting them for v3.


> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
> 
> 
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c | 8 ++++++++
>>   1 file changed, 8 insertions(+)
>>
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/ 
>> vfio_ap_ops.c
>> index 10430b9446db..dfb3928d4dc2 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -1832,6 +1832,7 @@ static const struct attribute_group 
>> *vfio_ap_mdev_attr_groups[] = {
>>   static int vfio_ap_mdev_set_kvm(struct ap_matrix_mdev *matrix_mdev,
>>                   struct file *kvm_file)
>>   {
>> +    DECLARE_BITMAP(apm_filtered, AP_DEVICES);
>>       struct kvm *kvm;
>>       if (!kvm_file)
>> @@ -1850,6 +1851,13 @@ static int vfio_ap_mdev_set_kvm(struct 
>> ap_matrix_mdev *matrix_mdev,
>>           kvm->arch.crypto.pqap_hook = &matrix_mdev->pqap_hook;
>>           matrix_mdev->kvm = kvm;
>> +        /*
>> +         * The queue state may have changed since shadow_apcb was last
>> +         * computed (e.g., a reset that was not confirmed when the
>> +         * previous guest was torn down). Re-filter so a queue that is
>> +         * not passable is never handed to this guest.
>> +         */
>> +        vfio_ap_mdev_filter_matrix(matrix_mdev, apm_filtered);
>>           vfio_ap_mdev_update_guest_apcb(matrix_mdev);
>>           release_update_locks_for_kvm(kvm);
>>       }
> 

