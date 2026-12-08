Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742874;
	b=sPebZZRUh5GVW5+4OySMgmLmAnwXwbXomGYlCirXbVvlyUK9VepGtaMGJ4Pg1EqVWn9M
	 TGUcpGX4kudtrVauyknd1EpbIO3QXRDLiE5tsWZ5e8lgTzqBHLh8GJXcW/IJAcwRj+l++
	 7uJVfpY0oLkSa7nNGSOQLcErpmdmGlVDdUpkaXNPTX7XQ64FO/4acrzH+JPrJtu9Ff47+
	 +FjbEeXXIUY2L8yAJ4BmTF60sKkdOknNmdw7AaI4a2jcO3QlLDNBMkYtYLiyoUBq1/HAU
	 Vk8lik0hV2P6fh2+rFpnSTnfSj4f8BjanzbrSvf5FaRcQvIFxrFLAGxVUuWtC4YXjBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B4hK2wKhgw/tSPq3+SwJty/1DRYvroHDiZD0C9COGvk=;
	b=qpytI9CPAQFjqlMqDfzb3fP5UdnqZPJdH0khmDAunL6kQ3qZLBdswTMsFbeXHnRD5iFG
	 6uqPTp27htr2PEnOxpm0qtg2gQ5QwUFt8t/5Gn4siUrhSzCC3ImkP9E5j9btvSjw8ySya
	 3RL33gTKKIgCdTHifHwx+V+epJ/O71coVrzdIUGGtJPaPKIL30D4jcuuxvQF7+ONF5ABJ
	 acmUAOS1WVL3eH7MDgWPYKvImFnhR4L3MMCgnw2sYN588ZQmtBeINApMSyQnvZONadtoy
	 9agp6PI8ZHMqAcVTMRVbQlloUlR/94suJ3joP2sHHf+wXphIj22mZ7d4QM/MkDk8dDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=idFXtoQP;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22083606A32D;
	Tue,  8 Dec 2026 15:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22083606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=idFXtoQP
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F0LHK1144433;
	Tue, 8 Dec 2026 15:14:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=B4hK2w
	Khgw/tSPq3+SwJty/1DRYvroHDiZD0C9COGvk=; b=idFXtoQP7Zf68Rokq1VopF
	TgXEr84IFQ6KKwZvt/sWEfHS0EL6MIWu7BByOM7qykNONkEOOxO+fxhnJ9k7knNr
	BYguptUJ2f1w4tE8PgCg3zphRxBT6DR6d38wx0ZG+MS8bMaAGxj7110RddNjZi3B
	asDhf11p9Z191FXFJXijtzpkFH2nVaOsb2jSg0uEzFtkNQw/DCE35rA0LOmM+FAs
	xlIHREBuX67avCx0GrcZXJmdAH57+eiCAvdrZwCgxXm/JPelZTvQZ7MM1dpT17DD
	+h3aCKxITbbDhsphPsoR96LVcW2TQ8++7VO7rwabuccF2bnmDYVxEIDa6zAiuP3Q
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qbc07-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:14:32 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnJwZ1190626;
	Tue, 8 Dec 2026 15:14:32 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehas40-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:14:32 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8FEVVY16777928
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:14:31 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0FEA158061;
	Tue,  8 Dec 2026 15:14:31 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 97C385805D;
	Tue,  8 Dec 2026 15:14:30 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:14:30 +0000 (GMT)
Message-ID: <c4c0bdb3-831a-4c6e-bad5-be4ff306ba41@linux.ibm.com>
Date: Tue, 8 Dec 2026 10:11:17 -0500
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
Subject: Re: [PATCH v2 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-5-jjherne@linux.ibm.com>
 <sashiko-outbox-256250@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-256250@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: L4TkOuqK81XqpmYDOPnroi5PndWlrErT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfXycb8ONvnd4dz
 qUoYjLDYaZtR/WjKxLVLF9eRuWd6Qel643QvWT+cZA2UsJOJ0D7Ia2CRjnWxcAUT1zrFb4sPcZe
 WMl5S1/2nlA1W46ESCtv0WuQE5Fr0ocf1rYiRo9MyMFd/xDKMhZMkRKHAmD2WsO9Z96zeIWPm1N
 OiLhyZIHtkpe6SMXZcHr2PDz7XaKIZOupXIddDJr45O9TAqGZMSIth+4oudhZs/BS3s9XRHp5QL
 V9N8uLxnV2KJut4tPAkUg2Go9KLpqVyvEGD5oATOMhIlRfRI3r0XHfeyrPPcjCGy8TetOtA4whA
 yovLnXdrmWmb1OE4eUnd3W6TTzkHWrNHLwSd5KVsq8tg87yojByfZZG32P1/8bIAM6MNPYyhhMi
 De5bKiK0CxhV4u0sZ+FO834+5qCFXjAxS4PBJLBWxl0F/+P/e+JYn5xYLiykIzb0SOeS/nVDchO
 DDAdRJEA2QeNq97potQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfXxSyT9O5O+kzB
 2M+lNhnwOyDoRE24wGbWB+hN3bt/ftPhC4sly2NwCVFo7lvjWftZhpyk3WMOg8jGjp1C+LfNSRa
 Dj9T3VxMJBSCC5YpXLx0taZcCmqAC3k=
X-Proofpoint-GUID: L4TkOuqK81XqpmYDOPnroi5PndWlrErT
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b181ed8 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=ydWgLS2ak7s9Vm3l4uwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080052



On 12/8/26 6:04 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] s390/vfio-ap: missing must_unpin arg in vfio_ap_irq_enable()
>    breaks build
> - [High] s390/vfio-ap: unbounded folio leak via VFIO_DEVICE_RESET and
>    unmap_iova()
> - [Medium] s390/vfio-ap: get_page() in vfio_ap_leak_aqic_resources()
>    drops FOLL_PIN
> - [Low] s390/vfio-ap: get_page() on unrefcounted PageReserved page
> --
> 
> commit 7b9115f913a72c100790b97f8a509b633f14ba5f
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed
> 
> This commit adds vfio_ap_leak_aqic_resources() to take an extra page
> reference on the NIB page before unpinning it from VFIO when a queue reset
> or interrupt disable cannot be confirmed, and updates vfio_ap_irq_disable()
> to take a must_unpin parameter so guest PQAP(AQIC) calls do not leak pages.
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index 39bf15480437a..aac457eb52565 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> 
> [ ... ]
> 
>> @@ -286,12 +286,38 @@ static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
>>   	if (q->saved_iova && !WARN_ON(!q->matrix_mdev)) {
>>   		vfio_unpin_pages(&q->matrix_mdev->vdev, q->saved_iova, 1);
>>   		q->saved_iova = 0;
>> +		q->saved_page = NULL;
>>   	}
>>   }
>>   
>> +/**
>> + * vfio_ap_leak_aqic_resources - release the AQIC resources of a queue that may
>> + *				 still be able to store to the NIB
>> + * @q: The vfio_ap_queue
>> + *
>> + * VFIO requires the driver to unpin pages when it is told to invalidate a DMA
>> + * mapping, so the NIB page cannot stay pinned by VFIO. Take a reference of our
>> + * own on the page before it is unpinned and never drop it. The page can then
>> + * not be freed and reused for something else while the queue may still write
>> + * to it. This leaks the page (the whole folio if it is a large one).
>> + */
>> +static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
>> +{
>> +	if (q->saved_page) {
>> +		pr_warn_ratelimited("vfio_ap: APQN %02x.%04x: leaking NIB page to prevent reuse while the queue may still write to it\n",
>> +				    AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
>> +		get_page(q->saved_page);
>> +		q->saved_page = NULL;
>> +	}
>> +	vfio_ap_free_aqic_resources(q);
>> +}
> 
> [Severity: Medium]
> Does get_page() lose FOLL_PIN protection once vfio_ap_free_aqic_resources()
> unpins the page?
> 
> vfio_pin_pages() acquires a FOLL_PIN pin, whereas get_page() only takes a
> regular folio reference.  After vfio_unpin_pages() runs,
> folio_maybe_dma_pinned() becomes false even though the AP queue may still
> write to the NIB.
> 
> On file-backed guest memory, shrink_folio_list() then bypasses the
> folio_maybe_dma_pinned() check and calls filemap_release_folio() before
> __remove_mapping(), stripping filesystem metadata while hardware may still
> write to the folio.
> 
> On anonymous guest memory, fork() shares the page read-only via
> folio_needs_cow_for_dma() instead of copying it, and UFFDIO_MOVE allows
> moving it.
> 
> Using folio_add_pins(folio, 1) when folio_maybe_dma_pinned(folio) is true
> would preserve FOLL_PIN across vfio_unpin_pages().

Addressed in my reply to Sashiko's V1 comments.

> [Severity: Low]
> Can get_page() be called here on a PageReserved page with a zero refcount?
> 
> For a VM_PFNMAP mapping of a PageReserved page (such as an idle s390 dcssblk
> MEMORY_DEVICE_FS_DAX page mapped via /dev/mem with CONFIG_STRICT_DEVMEM=n),
> vfio_iommu_type1_pin_pages() returns pfn_to_page() without taking a folio
> reference.
> 
> Calling get_page() -> folio_get() then triggers
> VM_WARN_ON_FOLIO(folio_ref_count(folio) <= 0, folio) under CONFIG_DEBUG_VM
> and bumps _refcount from 0 to 1, which later trips DAX refcount warnings.
> Guarding with !PageReserved(q->saved_page) avoids touching reserved pages.
> 
> [ ... ]
> 

I don't think guest memory would ever be allocated this way. I'm going 
to opt to leave this check out unless a human advises otherwise :). As 
far as I can tell, the check doesn't seem to hurt anything so I could 
add it for v3, upon request.

>> -static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
>> +static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q,
>> +						  bool must_unpin)
> 
> [Severity: High]
> Was the call site in vfio_ap_irq_enable() missed when adding must_unpin?
> 
> drivers/s390/crypto/vfio_ap_ops.c:vfio_ap_irq_enable() {
>      ...
> 	default:
> 		pr_warn("%s: apqn %04x: response: %02x\n", __func__, q->apqn,
> 			status.response_code);
> 		vfio_ap_irq_disable(q);
> 		break;
>      ...
> }
> 
> This fails to compile with CONFIG_VFIO_AP enabled.  The later commit
> "s390/vfio-ap: Fix resource handling for rejected AQIC enable requests"
> removes this call, so this commit breaks bisectability and stable backports.
> Passing false here (or ordering that commit first) keeps it buildable.
> 
> [ ... ]
> 

Yes, this was missed. Apologies for the extra noise. :) Fixing for v3.

>> @@ -338,6 +369,9 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
>>   
>>   	WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
>>   		  status.response_code);
>> +	if (must_unpin)
>> +		vfio_ap_leak_aqic_resources(q);
>> +	return status;
>>   end_free:
>>   	vfio_ap_free_aqic_resources(q);
>>   	return status;
> 
> [Severity: High]
> Can an unprivileged VMM process still leak unbounded host memory by
> combining unintercepted guest PQAP(RAPQ)/PQAP(ZAPQ) with
> VFIO_IOMMU_UNMAP_DMA or VFIO_DEVICE_RESET?
> 
> Neither ioctl requires CAP_SYS_ADMIN or CAP_IPC_LOCK, and neither revokes
> the queue from shadow_apcb.  While a vCPU keeps the queue busy or resetting
> without KVM interception, userspace can trigger unmap_iova() or
> VFIO_DEVICE_RESET -> apq_reset_check() to call vfio_ap_leak_aqic_resources().
> 
> Because vfio_ap_leak_aqic_resources() calls vfio_unpin_pages(), it
> immediately refunds RLIMIT_MEMLOCK while permanently pinning the backing
> folio (including 1MB or 2GB hugetlb folios) past process exit.  Since the
> queue stays usable in shadow_apcb, the process can repeat this until OOM.

This is a known issue. A memory leak is better than corrupted host 
memory, which we get without this patch. Doing better is complicated and 
will require followup work.

