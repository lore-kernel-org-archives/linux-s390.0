Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950579;
	b=mAKgEtoHk1vhwp8vVbbxPzcyaTpHdxGbYNHQ4b1Np0lIla9V9ywpN6URko7Bp9kCzZVE
	 yr3IbhONHwzM5XZ3M8twfo8bvmyT9t5zvDqRc83HsXtOb9bhvQnT/aDf2yP/Mmt7/+vHG
	 /oUfbXQZrMBWWeVnqdCun617zha92wLjHic7OCIkcscW/bJJix523Gvg9RnWQ1Iq0OZ2f
	 kyVmO0Lsc1UvqtG6VZPvsA4lngRJYvWyOBnX/z0C7MLgdwqVHWzqf1C4Ph4diG9WfbJDR
	 8/18gw0Y28U68CyUvUNZjr1c0MYmgV47yCt/3LlmKnfUHiUKM8XlVcfKavXxZoA/dzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ocP5xKhk4awCgQwqddCXex7GREs0RHyIWu3Ae8wA6YU=;
	b=mYtzkgbuf5+mbX4iDu31vvhnVBvcgREx588Giz/kXmoWHdLT91hLEn6wVEu3Xe/L11Tn
	 R6MeDNK+8VJbqf+bo2+pQDKMChM3JTK3/KRc60mnCRoy166g6IOjcq4nKau1gdMVg7FIa
	 jgAH6GwzDzEiCK+evxG2TWUrRGrQgY0rRFdIADb2t8YjFr96itz+QlhZLK1AO+c4+8n80
	 C/N9tY41w8pozN3lAc3UyUCUzOdcGXMnOczVxo4q4WaoOe+d0A6I22iUZAQeynsU295H5
	 wEiWQJ+NTChdQFT1lNYnYbeV38POwUbKekB75Pxe2yVOVlnqH7PQmCILhmuMdAp/+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tuac4pyx;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E43B606A31A;
	Tue, 22 Dec 2026 14:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E43B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tuac4pyx
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEUPa83645263;
	Tue, 22 Dec 2026 14:42:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ocP5xK
	hk4awCgQwqddCXex7GREs0RHyIWu3Ae8wA6YU=; b=Tuac4pyx2wdSXKIGVwFTIU
	3A7OZbCZbHM/URpFdhWRm23BM0mvQVvzp+wbs+FHCyb3puyEaByC1yOMtp7OyVKg
	x8Tv35ycdVBZTXWMvAdsv6voI3GxSqLEvbLK2W3tM3kAzjch3Gx4XTGg/3qHQqqP
	ShoSPlBjERgSRqtUtWt49LJh/G/CvWQAyQyZbUesoZXHfRj5sDm+iJGIx/oHRSRr
	HmY6xmiNGy7ijmfUklOV2HZlE5FCK9/S7LWY7OmS6xy/Zb5XyCiYKC/PqyYi39AW
	CkUJxVyMF3PH7rB8FrTpibSHyNjkvFgA0+wXQHjlRbT3PO3UJ3xpjc3usLG7V9Dg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfug1t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:42:57 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEMGqq767778;
	Tue, 22 Dec 2026 14:42:56 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtg7sj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:42:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMEgtOI32637626
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 14:42:55 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2B4895805D;
	Tue, 22 Dec 2026 14:42:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 22AFB5805A;
	Tue, 22 Dec 2026 14:42:54 +0000 (GMT)
Received: from [9.61.9.220] (unknown [9.61.9.220])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 14:42:54 +0000 (GMT)
Message-ID: <ae2bd953-9a3d-46e4-811e-3a2e9974aaac@linux.ibm.com>
Date: Tue, 22 Dec 2026 09:40:10 -0500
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
Subject: Re: [PATCH v5 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Anthony Krowiak <akrowiak@linux.ibm.com>,
        Jared Rossi <jrossi@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
 <20261221195330.160808-5-jjherne@linux.ibm.com>
 <sashiko-outbox-283317@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-283317@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: LqIyt8ZTRbO7uObu7679wo3uJ0FPY8tU
X-Proofpoint-GUID: LqIyt8ZTRbO7uObu7679wo3uJ0FPY8tU
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2a8c71 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=4O1LPkKjXFJ89rcEsx8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfXyc0+rqkGDDKj
 4PkJNIhBTd/8KNY8MUUpmE79UaZ8pAH2tn61U/W+8jJ6mcMY00KXzaDU7gRklnnaSSRuq8x9m15
 pQLZmlboK+AqBTLd7AyjcipAtjTWCf8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfXy4IFMdWG4rFC
 6nDCsmn0Vjb0NC6S7Kj+jAzk5/fihrx0M3UPUr5FBEcIaIC2m6RijY6LJex4P6/jA1eiD2yM80l
 nq5d1lpqL2BwRL4637lfjiUNDrGZjBVltc7pr5T47Wxp64MRyTCi6Rac7J9vYJd4Q5DisOSuI7p
 O1TzhUBN66DSMeBjDHu+Gs4JjNdSYxZFZrUuFT/u5fWLKYTmEmA8XU2HFA/byba/rBnb1ZS/05T
 Lt9pMZffIeCmnyMd6sGtJyJjttDmKbx9c4+VvdHfdiMh+yBi5gnx7AvexcJWzdFQq1EQ+07V8Gr
 hvdllH7lbEWlE1TQYMP5rWnATs1RxQJJQriwkCKkAo3QeNQ7/gPyZG1IbxAg0GxxgdFwbTW4mab
 O55ElYsSxKu2+6EW+9DRkxzXfHPJ4Ey3LX/inRdFLN2OhFBNdi0OQhUuEVlBPrLSqcVABKRMBOB
 jX5rWceAfMj3yxTwcag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220041



On 12/21/26 4:07 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] s390/vfio-ap: vfio_ap_leak_aqic_resources() leaves GISA
>    sie_page2 unprotected
> - [Medium] s390/vfio-ap: unhandled SE state-change and async RCs in IRQ
>    disable
> - [Medium] s390/vfio-ap: get_page() in vfio_ap_leak_aqic_resources()
>    drops FOLL_PIN
> - [Low] s390/vfio-ap: vfio_ap_irq_disable() leaves stale status_bits on
>    BUSY
> - [Low] s390/vfio-ap: get_page() called on unrefcounted PageReserved
>    page
> --
> 
> commit 89a63ab9f12c2c862dd1d7055f065e16cf04e614
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed
> 
> This patch takes a permanent page reference on a queue's NIB page and
> fences the queue before unpinning it from VFIO whenever a queue reset or
> forced IRQ disable cannot be confirmed.
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index d514e1ea0cdc5..8b1e585047c70 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> 
> [ ... ]
> 
>> +static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
>> +{
>> +	if (q->saved_page) {
>> +		pr_warn("vfio_ap: APQN %02x.%04x: leaking NIB page to prevent reuse while the queue may still write to it; queue fenced until unbound and rebound\n",
>> +			AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
>> +		get_page(q->saved_page);
> 
> [Severity: Medium]
> Does get_page() lose FOLL_PIN protection once vfio_ap_free_aqic_resources()
> calls vfio_unpin_pages()?
> 
> get_page() only takes a plain folio reference, so folio_maybe_dma_pinned()
> becomes false after the VFIO unpin even though the hardware may still write
> to the NIB.  MM paths that gate on folio_maybe_dma_pinned() rather than
> folio_ref_count() are then bypassed: for example, shrink_folio_list() can
> strip filesystem buffers from file-backed guest memory via
> filemap_release_folio(), and UFFDIO_MOVE or fork() can move or share an
> anonymous NIB folio without DMA COW.
> 
> Calling folio_add_pins(folio, 1) while the folio is still DMA-pinned (with
> a fallback to folio_get()) before vfio_ap_free_aqic_resources() would keep
> folio_maybe_dma_pinned() true.

Addressed in reply to Sashiko v1 comments. tldr: Invalid concern.

> [Severity: Low]
> Can get_page() be called on an unrefcounted PageReserved page here?
> 
> With legacy VFIO type1, vfio_iommu_type1_pin_pages() returns struct page *
> for pfn_valid() VM_PFNMAP mappings without taking a folio reference.  If
> such a mapping points at an idle MEMORY_DEVICE_FS_DAX page (PageReserved
> with _refcount == 0), folio_get() trips VM_WARN_ON_FOLIO() under
> CONFIG_DEBUG_VM and leaves _refcount stuck at 1 because put_pfn() skips
> reserved PFNs.
> 
> Guarding the refcount grab with !PageReserved(q->saved_page) or
> folio_maybe_dma_pinned() would avoid touching unrefcounted reserved pages.
> 

Addressed in reply to Sashiko v2 comments. tldr: Invalid concern.

>> +		q->saved_page = NULL;
>> +		q->fenced = true;
>> +	}
>> +	vfio_ap_free_aqic_resources(q);
>> +}
> 
> [Severity: Medium]
> Does vfio_ap_leak_aqic_resources() leave kvm->arch.sie_page2 unprotected
> after VM teardown?
> 
> vfio_ap_irq_enable() programs two host physical addresses into the queue
> via ap_aqic(): h_nib and the GISA address inside kvm->arch.sie_page2.  This
> helper retains only q->saved_page and unregisters the GISC, so when the VM
> is destroyed, kvm_arch_destroy_vm() frees kvm->arch.sie_page2 while the
> unreset queue still references its physical address.
> 
> If that 4KB slab page is reallocated and the queue later delivers an
> interrupt, hardware can corrupt the reused slab memory or chain it onto
> gib->alert_list_origin, causing process_gib_alert_list() to dereference a
> wild kvm pointer in interrupt context.
> 
> [ ... ]
> 

Addressed in my reply to Sashiko's V1 patch 2 comments. tldr: 
Pre-existing. Valid, but insanely rare. Will fix anyway in followup.


>> @@ -318,7 +363,11 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
>>   		switch (status.response_code) {
>>   		case AP_RESPONSE_OTHERWISE_CHANGED:
>>   		case AP_RESPONSE_NORMAL:
>> -			vfio_ap_wait_for_irqclear(q->apqn);
>> +			if (!vfio_ap_wait_for_irqclear(q->apqn)) {
>> +				/* IRQ disable could not be confirmed */
>> +				status.response_code = AP_RESPONSE_BUSY;
>> +				goto end_unconfirmed;
>> +			}
>>   			goto end_free;
> 
> [Severity: Low]
> Does setting only status.response_code leave stale status_bits from the
> AP_RESPONSE_NORMAL response?
> 
> When handle_pqap() returns this status to the guest, it copies the full
> 32-bit qstatus word into gr1 with CC=3.  Zeroing status.value before
> setting status.response_code would match the other synthesized error
> responses in this file.
> 
> [ ... ]
> 

Not valid. The status bits reflected to the guest are not stale, they 
are what the AP hardware reported on the last ap_aqic() call.

>> @@ -327,17 +376,22 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
>>   		case AP_RESPONSE_Q_NOT_AVAIL:
>>   		case AP_RESPONSE_DECONFIGURED:
>>   		case AP_RESPONSE_CHECKSTOPPED:
>> -		case AP_RESPONSE_INVALID_ADDRESS:
>> +			/* Queue is not operational, it cannot store to the NIB */
>> +			goto end_free;
>>   		default:
>> -			/* All cases in default means AP not operational */
>> +			/* Unknown whether the interrupt was disabled */
>>   			WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
>>   				  status.response_code);
>> -			goto end_free;
>> +			goto end_unconfirmed;
>>   		}
>>   	} while (retries--);
> 
> [Severity: Medium]
> Can AP_RESPONSE_STATE_CHANGE_IN_PROGRESS or Secure Execution async
> association errors (AP_RESPONSE_ASSOC_SECRET_NOT_UNIQUE,
> AP_RESPONSE_ASSOC_FAILED) hit default here and prematurely leak and fence a
> healthy queue?
> 
> vfio_ap_zapq_status_check() treats AP_RESPONSE_STATE_CHANGE_IN_PROGRESS as
> a transient retryable state, and apq_status_check() notes that after a
> failed guest PQAP(AAPQ), subsequent AP instructions return those async
> response codes until the queue is reset.  Because neither
> vfio_ap_irq_disable() nor vfio_ap_wait_for_irqclear() handles them, an SE
> guest triggering them during unmap_iova() hits WARN_ONCE() and immediately
> jumps to end_unconfirmed, leaking the NIB folio and fencing the queue
> without retrying.

This is pre-existing, but valid. It should be rare, and not particularly 
damaging. Still worth a fix, noting for follow-on work. Not needed for 
this patch.

