Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344495;
	b=FWRdNXx3WnyJUxIXDhAbWtGwmTeTI9Y0DDjYgcGsd0p/Rm+JiuQy7Leh6woryFzbq54K
	 VhDPHMCw3hAO/5Mgn0iEuOz1y8o00Wh036JCQ60KFUaThTk/0mwYFVlis8FuYbCWeqJFr
	 emZUiE2vV2MAB3kMHQTMRpXwS0/3tqEeVga4AZ2FwPDaZgpNnkS0ay8u5vvIepln7xFb8
	 uBODemmAm17qcnHdcjQ6hExOcwkzAYqENWfDHmyulJVrsyl087hnIKR6p/M8ew9FUxfD0
	 vS9Oo1dbWOUminkaFYKqrTk3ThZg0jPBhUdU0D4BR9XB4kq2/rKQY+78W8zluisdDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZlTqQV0bIdSciZ0miENlmoDE5Nc/dg4+UtL3ZkRgJEw=;
	b=NgIVJ3F2EgbQk652vwPLzG37pCFPskyvY+Q51sQw/WKncrKCShnFMGHK/el1ZZ4P1MTP
	 oo/W6Q3oEqhvrq86zV7FobYmx6fGMSJqIbeoZcgkDCG9JMIXKsDL1s0y7aFM2WvPVXFpy
	 X0s2w/ZuxOcYdjyd/TeFrs7sB8jEkC/pZls6GHQJniuF8o3RZDUuSm1A+TMb8F9TxxBBi
	 HOuG0+/6ivBiJOcdLvBbmFP2CWZRgCu037uxpKWCiMsZ/KSnurhVesVHHIJpeGfh+5pJA
	 mQBKjNwkqs1TdzgVugnvhBfSHWTyksJm8ymRM2nghyJUHQX5Ofb7yMxFq3TzrdQ/Mfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZhgQTEwL;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7365606A33D;
	Tue, 15 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7365606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZhgQTEwL
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0LMv3555522;
	Tue, 15 Dec 2026 14:21:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ZlTqQV
	0bIdSciZ0miENlmoDE5Nc/dg4+UtL3ZkRgJEw=; b=ZhgQTEwLkUrwbRlyXLD4C3
	rbTCQWMTkmnZeWFlBtMFVCe+MtcrI/gXHabv1QmXahov3sj0EfWXETWwc1vD/1Lb
	Ac6NYLbDu/xpODh2IfZ2mD9dmmPbzOFzzOaqOkbIf+xt7Z1nl++R2kAyu8XcX4no
	Ezsf8O21oN4Oa911TMMJyBvLkLMHXCrW+wZJ/yIoytXXZD2evratRcqjLpQ0nk+/
	uhkXQs+Gq65FXrCdrT/doeu8jM/rV+wFyuLbXnfYdTGSVX6ttfQArBmuY29y4VM7
	guGzz6q2P6Xosey+6NmdbpRdKg/B2BvFq56gLcNH/CP3H2yXRQJpANzO3ZCVyknQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfq3rt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:33 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4NnJ1780418;
	Tue, 15 Dec 2026 14:21:32 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvhtqk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:32 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFELVYn25625200
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 14:21:31 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 13B5858056;
	Tue, 15 Dec 2026 14:21:31 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B41C55805A;
	Tue, 15 Dec 2026 14:21:29 +0000 (GMT)
Received: from [9.61.55.191] (unknown [9.61.55.191])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 14:21:29 +0000 (GMT)
Message-ID: <1da9a6bb-9b21-4baf-be7d-a6d18a9972c2@linux.ibm.com>
Date: Tue, 15 Dec 2026 09:17:10 -0500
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
Subject: Re: [PATCH v3 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Anthony Krowiak <akrowiak@linux.ibm.com>,
        Jared Rossi <jrossi@linux.ibm.com>
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-5-jjherne@linux.ibm.com>
 <sashiko-outbox-264467@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-264467@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: EV6DNmuRFzWKuoCGeHPdIp3cV8t4GkHv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX0yMvbBJ4NzOX
 0fJ5uuy5P1h+T3mWWVh8UbZnNY+9CFt4kBPX3hs1FzVOODT2bysXRF/olr/uPrsQSjBbQRnwIdF
 7g5iklJpMdPCyPovdJVhMgJhoM1ahOM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX5X5hj3KuHXNN
 kjBMiLShCE9g4HhmTQwR/0ZRIqOdMhlLDuLjtwc+4F1nO5xqh/9FL5R7mQtu3VhQ+LW40kz713J
 R8GZExDCCsLlNb91ZhTwdQB8X6WAiQVkMfgfdKAV03S1sI1HZJktMxLwHmfvO8zcqQDgt9NJlcc
 lZair9f91khvwlYQORLABWjEwuk1LXc8pdBg4ZN9cwJsnNyvcQ62bHTc/HR5qNGi/I18DzNAZiL
 iO5B8PAtSCfkzZZO1Z9tPBxBtHS9XHg5F8OdxqaQ6XTHD7PAz/Uqc1kqpF2bKHdl9vCVwvjoeZ5
 beYdwYXG8qT9lj6ngE96DIcA46b+Zt01j4K/XqHMgJuBV2eLTE5dj33H6SGJfNC3Cn8bcuewJZx
 z8YKUP2x5laL4BVmMZvw/80lXeKMmJeFQO2Y0ylGBvhPhaUd1NetsYj+efTlgfITrGeWQm+bj1h
 dDsP/tcwyZnvJiTYCCQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b214ced cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=MGagdGMSGhSHYMtSP_cA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: EV6DNmuRFzWKuoCGeHPdIp3cV8t4GkHv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055



On 12/11/26 2:53 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] s390/vfio-ap: unbounded folio leak via VFIO_DEVICE_RESET and
>    unmap_iova()
> - [Medium] s390/vfio-ap: apq_reset_check() ignores retried ap_zapq()
>    error codes
> - [Medium] s390/vfio-ap: get_page() in vfio_ap_leak_aqic_resources()
>    drops FOLL_PIN
> - [Medium] s390/vfio-ap: vfio_ap_leak_aqic_resources() leaves GISA
>    sie_page2 unprotected
> - [Low] s390/vfio-ap: get_page() called on unrefcounted PageReserved
>    page
> --
> 
> commit a120298ab698642cc6706f04577a05f0544877b1
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed
> 
> This commit takes a private reference on the NIB page before unpinning it
> from VFIO whenever a queue reset or DMA-unmap IRQ disable cannot be
> confirmed, so VFIO can complete unmaps while the page stays out of reuse.
> It also keeps the VFIO pin when a guest-initiated PQAP(AQIC) disable cannot
> be confirmed so the guest can retry without leaking host memory.
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index 14c2d630d5930..bd0c6fe686c6e 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> 
> [ ... ]
> 
>> @@ -286,28 +290,61 @@ static void vfio_ap_free_aqic_resources(struct vfio_ap_queue *q)
> 
> [ ... ]
> 
>> +static void vfio_ap_leak_aqic_resources(struct vfio_ap_queue *q)
>> +{
>> +	if (q->saved_page) {
>> +		pr_warn_ratelimited("vfio_ap: APQN %02x.%04x: leaking NIB page to prevent reuse while the queue may still write to it\n",
>> +				    AP_QID_CARD(q->apqn), AP_QID_QUEUE(q->apqn));
>> +		get_page(q->saved_page);
>> +		q->saved_page = NULL;
>> +	}
> 
> [Severity: Medium]
> Does taking a plain folio reference with get_page() lose FOLL_PIN protection
> once vfio_unpin_pages() runs?
> 
> get_page() only increments the folio refcount and leaves the DMA pin count
> unchanged, so folio_maybe_dma_pinned() becomes false after VFIO drops its
> pin even though the AP queue may still write to the NIB page.  Under reclaim
> on file-backed guest memory, shrink_folio_list() then bypasses its
> folio_maybe_dma_pinned() check and calls filemap_release_folio() before
> __remove_mapping() checks the refcount, stripping filesystem metadata from a
> hardware-writable folio.  Anonymous memory similarly loses DMA COW
> protection on fork() and UFFDIO_MOVE protection.
> 
> Calling folio_add_pins() (guarded by folio_maybe_dma_pinned()) before
> vfio_ap_free_aqic_resources() would keep FOLL_PIN active across the unpin.
> 

Addressed in my reply to Sashiko's V1 comments.

> [Severity: Low]
> Can get_page(q->saved_page) run on a zero-refcount PageReserved page under
> legacy VFIO type1?
> 
> For a VM_PFNMAP PageReserved mapping (such as s390 dcssblk FS-DAX pages
> mapped via /dev/mem when CONFIG_STRICT_DEVMEM=n), vfio_iommu_type1_pin_pages()
> returns pfn_to_page(phys_pfn) without taking a folio reference while the
> idle FS-DAX page has _refcount == 0.  get_page() -> folio_get() then hits
> VM_WARN_ON_FOLIO(folio_ref_count(folio) <= 0, folio) and leaves _refcount
> stuck at 1, tripping later DAX warnings and leaving dax_busy_page()
> permanently true.
> 
> Guarding the pin/refcount with !PageReserved(q->saved_page) or
> folio_maybe_dma_pinned() avoids touching unrefcounted reserved pages.
> 

Addressed in my reply to Sashiko's V1 comments.

>> +	vfio_ap_free_aqic_resources(q);
>> +}
> 
> [Severity: Medium]
> Does vfio_ap_leak_aqic_resources() leave the GISA page unprotected after VM
> teardown?
> 
> vfio_ap_irq_enable() programs the queue with both h_nib and
> virt_to_phys(gisa) >> 4, where gisa lives inside kvm->arch.sie_page2.
> vfio_ap_leak_aqic_resources() only holds a reference on the NIB page and
> then unregisters the GISC and unpins from VFIO, allowing VM destruction to
> proceed and kvm_arch_destroy_vm() to kfree(kvm->arch.sie_page2).
> 
> If the unreset queue later delivers an interrupt after sie_page2 is
> reallocated from slab, hardware or millicode can overwrite the reused page
> and, if linked onto gib->alert_list_origin, cause process_gib_alert_list()
> to dereference a wild struct kvm pointer.  Because sie_page2 is slab memory,
> get_page() cannot be used on it directly.
> 
> [ ... ]
> 

Addresed in my reply to Sashiko's V1 patch 2 comments.

>> @@ -1874,7 +1921,7 @@ static void unmap_iova(struct ap_matrix_mdev *matrix_mdev, u64 iova, u64 length)
>>   
>>   	hash_for_each(qtable->queues, loop_cursor, q, mdev_qnode) {
>>   		if (q->saved_iova >= iova && q->saved_iova < iova + length)
>> -			vfio_ap_irq_disable(q);
>> +			vfio_ap_irq_disable(q, true);
>>   	}
>>   }
> 
> [Severity: High]
> Can unprivileged VFIO userspace still leak unbounded host memory and bypass
> RLIMIT_MEMLOCK via VFIO_IOMMU_UNMAP_DMA and VFIO_DEVICE_RESET?
> 
> vfio_ap_leak_aqic_resources() takes a permanent reference on the whole
> backing folio (including 1MB or 2GB huge pages) and immediately calls
> vfio_unpin_pages(), which refunds RLIMIT_MEMLOCK in
> vfio_unpin_page_external().  Because KVM only intercepts PQAP(AQIC) and not
> PQAP(RAPQ) or PQAP(ZAPQ), a guest vCPU can keep the queue busy or resetting
> across the ~100ms retry window in unmap_iova() -> vfio_ap_irq_disable(q,
> true), or across the 2-second timeout in apq_reset_check() during
> VFIO_DEVICE_RESET.
> 
> Neither path clears the queue from shadow_apcb or the guest APCB, so a
> non-root VMM can map a new folio, re-enable AQIC, and repeat until host RAM
> is exhausted.  While earlier discussion noted this as deferred to follow-up
> work, both paths remain reachable without elevated capabilities, and
> VFIO_DEVICE_RESET is not subject to the VFIO DMA-unmap unpin requirement.
> 
> [ ... ]
> 

Addressed in my reply to Sashiko's V2 comments.


>> @@ -2009,22 +2057,23 @@ static void apq_reset_check(struct work_struct *reset_work)
>>   		    q->reset_status.response_code != AP_RESPONSE_STATE_CHANGE_IN_PROGRESS) {
>>   			/* Tapq rc is 0, and the last zapq was accepted. */
>>   			memcpy(&q->reset_status, &status, sizeof(status));
>> -			if (q->saved_isc != VFIO_AP_ISC_INVALID)
>> -				vfio_ap_free_aqic_resources(q);
>> +			vfio_ap_free_aqic_resources(q);
>>   			return;
>>   		}
> 
> [Severity: Medium]
> Can apq_reset_check() treat a failing or unrecognized response from a
> retried ap_zapq() as a completed reset?
> 
> Unlike vfio_ap_mdev_reset_queue(), the retried ap_zapq() at the end of
> apq_reset_check() stores status into q->reset_status without checking
> status.response_code.  If that retried ap_zapq() returns an unrecognized or
> non-retryable error code and the next ap_tapq() returns AP_RESPONSE_NORMAL,
> the negative exclusions above pass.
> 
> apq_reset_check() then overwrites q->reset_status with AP_RESPONSE_NORMAL,
> making an unreset queue passable to a later guest, and calls
> vfio_ap_free_aqic_resources(q) instead of vfio_ap_leak_aqic_resources(q),
> unpinning the NIB page while the queue may still write to it.  Validating
> the retried ap_zapq() response code as in vfio_ap_mdev_reset_queue() and
> requiring q->reset_status.response_code == AP_RESPONSE_NORMAL here would
> close this gap.
> 

Same issue Sashiko pointed out in this version's patch 1. Fixed for v4.

