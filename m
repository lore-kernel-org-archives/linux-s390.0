Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722498;
	b=fvJymdbEAnPrc6eX6s1Dq91thkcKBTisqD27qZPjDHI4PBZ0Il5UD+4Sk0hmFzdjsdZP
	 sF4zYcruZUssTmj76F3VORhlgRF8Fmg7W4nuuLDEqtnvxm8DIA8Sb9+0RZcDrCrvWnWz4
	 ZdvOknvwoTEG+8uUSjhZHHV0Qx3mypIQQkgSDPofegqPkuCkJp8BO6/tknyJgt6P5/d3M
	 S3u9nYdOG3HRq4xNCTF9AmVz6xQZAhcC0+sEryEHJq4tZaGj1Ch0ulssgSHUuIrnSTFDM
	 WyI05OtQkKs+KW1CPdZrkC0d0LbMGOLYG84iOGWVt9wX/aDSoqgAoztOFeRvO5JLt+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JL4jGsV0w/UF2M/R6ejHh2O3rb1DB26QTpCeiO7Cd7w=;
	b=tD0czHcsx2QWZa7oj4HAzLEtbE7N7/P7Mwozs8lgUacyznSFdoceqArMW4GevSEyUSN+
	 QxkobB57IwKf1fVOO8Z8CBX4f7dzeJQpjC5faI6xfdPJ1iMxppZkyKvEbfsTAFVXqOIKv
	 pTZcouiC8qmxbeEsxNZahzQPubQSuZuE3c6eEFtGjuk+bbFd3O8pQeEtUyCKGCOCLp/LR
	 S448adojrQiKFrXol/l4gEy3b4h8C8cRQ0eSBJcE8IDKrosmiZkw67Yisr1W3zYMFc7rn
	 vpQeoDqsWzH8mzhzq7+rxbwgK6DZv/tmPfi6CZYorTy0sEGf0MA2FfXp1EgmcB337MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aLyN2Ti9;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E24606A31D;
	Tue,  8 Dec 2026 09:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aLyN2Ti9
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUiSB3167964;
	Tue, 8 Dec 2026 09:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=JL4jGs
	V0w/UF2M/R6ejHh2O3rb1DB26QTpCeiO7Cd7w=; b=aLyN2Ti99KxyP+0MIRQopT
	ngSTq37HXLozg5qB8/3G1YXtQ1+CQ+PJE892jlWeu0HkKZm6arOjxIWXusM7kR7B
	VqWp3VqEnFu1bJKW7ogQqSWZQ8g0v6zgxM7xgrgopk9JeJ8uk+/X9Egn2RReiORE
	oZCb3uS9AD/oS+Ug1F/Yz+uJcobb35fxptiPTz5pLxvxeXnjiclsBIG6ZA+faatO
	fVLcoJueF6x06DXNPqQMvX62NFQr6wH4uj6cGDxDDn0TRW3v35fuANWhB3KciE2e
	AMT1VB7pNgHSzGT0wk/VnWDnoMVUavhqZhuBi6FRc2Wkfr7MsWptc2lFUoQ7rWHw
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca435j34-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:57 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88nw4A3029570;
	Tue, 8 Dec 2026 09:34:56 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxsk2t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89Yt5738797842
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:34:55 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 11CEC5805F;
	Tue,  8 Dec 2026 09:34:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6B8C058054;
	Tue,  8 Dec 2026 09:34:54 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:34:54 +0000 (GMT)
Message-ID: <267ed125-0f5b-4b6d-ad66-088ca95bea64@linux.ibm.com>
Date: Tue, 8 Dec 2026 04:22:18 -0500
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
Subject: Re: [PATCH 3/5] s390/vfio-ap: Hold a private NIB page reference when
 a reset is unconfirmed
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261203214531.1395796-1-jjherne@linux.ibm.com>
 <20261203214531.1395796-4-jjherne@linux.ibm.com>
 <sashiko-outbox-248733@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-248733@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX81IQjLf3UyTH
 oMplnHN2LE9mnHHlh+4DkIU4kv5In3IF+kTY5OKwGEmBgUhNHgv1G9xsHjsWOPQ1YFnuk1JrVIc
 rQ9iESLt9v7qozyjgqpC1FcPgFgtL4AOACadMyu4adTDj7384uBR6Xl5UrPYw4CATaYxLp9tiHE
 1fYKB5DwnBcLJ4WzbAKUIOkWcyXd1j1PLyfOSSHWn9T6tRR5PLPj7md47sFDaByyyO+NgqkBYIV
 LFDX1pMGzi8eRZk85TiLH9c2n/booWCJpujmVXP1wCvPwY9zp8NyPHug7ISYIsMNqjS4lY6Xqac
 trYjD3/Qbnp3P9Ab9qX5usF+xXlW65DL8Xuk+X0W1IMHKu8dxjZ5hN+2MgJpTZPuM/g0KEkyttR
 Yk940+sg5e1f/vAsGprAWlRPeX8F6mA/a9gG4BZxizr+MXx/vuzNqjX7w2c00191p9Xbv+t2RBg
 vHHXEVBMafcCjd5Y6cA==
X-Proofpoint-GUID: VJam0FwMVnsyihfYxtu3zxhd1zT3lnO1
X-Proofpoint-ORIG-GUID: VJam0FwMVnsyihfYxtu3zxhd1zT3lnO1
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b17cf41 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=dhyvE7zQES5NOJ2vuyQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2q1WD1jY6nyF
 RQVAKIQmBUPfrqUwm85ebLmEpPzl4jj1YAF+riewieXaNQZj9HlQzWZt7fQrjxTBzqsJ5mlCQ/x
 alqA3KyY7Xnt/SB2zCQZ18cg7O6hbyM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030



On 12/3/26 5:14 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] s390/vfio-ap: guest-triggerable permanent folio leak in
>    vfio_ap_irq_disable()
> - [Medium] s390/vfio-ap: get_page() in vfio_ap_leak_aqic_resources()
>    drops FOLL_PIN
> --
> 
> commit 3b9e364f526db43b7ae435971ce6e07ced29e979
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: Hold a private NIB page reference when a reset is unconfirmed
> 
> This commit saves the pinned NIB struct page in vfio_ap_queue and adds
> vfio_ap_leak_aqic_resources() to take an extra page reference before
> unpinning from VFIO when a queue reset or IRQ disable cannot be confirmed.
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index fba6f256ce77a..d460337e365f2 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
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
>> +	vfio_ap_free_aqic_resources(q);
>> +}
> 
> [Severity: Medium]
> Does get_page() lose FOLL_PIN DMA protection once vfio_unpin_pages() runs?
> 
> get_page() only takes a plain refcount, so once vfio_unpin_pages() drops
> VFIO's pin, folio_maybe_dma_pinned() becomes false while hardware may still
> write to the NIB.  Paths gated on it, such as shrink_folio_list() on
> file-backed guest memory, then lose DMA protection.
> 
> Also, if VFIO type1 maps a VM_PFNMAP reserved page without GUP pinning,
> get_page() on a zero-refcount page can hit VM_WARN_ON_FOLIO().  Using
> folio_add_pins(page_folio(q->saved_page), 1) when folio_maybe_dma_pinned()
> is true would preserve FOLL_PIN semantics and skip non-GUP reserved pages.
> 
> [ ... ]

Yes, I believe we lose FOLL_PIN DMA protection. But in practice, I don't 
think this matters because the extra reference stops the page from being 
freed and reused. The hardware can't write into memory that now has this 
reference held. I'm no expert in this area but it looks to me like the 
extra reference should still make `folio_ref_freeze()` fail in 
`__remove_mapping()` when `shrink_folio_list()` tries to reclaim the 
folio, so the page can't be freed or reused while the hardware may write 
to it.

This is only the failure path for an unconfirmed reset, and the 
alternative before this patch was an orphaned pin that could hit the 
`BUG_ON` in type1. I'm not an mm expert, so I'm happy to consider a 
switch to `folio_add_pins()` if someone thinks it's really needed.

>> @@ -338,6 +363,8 @@ static struct ap_queue_status vfio_ap_irq_disable(struct vfio_ap_queue *q)
>>   
>>   	WARN_ONCE(1, "%s: ap_aqic status %d\n", __func__,
>>   		  status.response_code);
>> +	vfio_ap_leak_aqic_resources(q);
>> +	return status;
>>   end_free:
>>   	vfio_ap_free_aqic_resources(q);
>>   	return status;
> 
> [Severity: High]
> Can an untrusted guest use this path to permanently leak host folios?
> 
> handle_pqap() calls vfio_ap_irq_disable() on guest PQAP(AQIC) with IR
> clear, while PQAP(RAPQ) and PQAP(ZAPQ) run in SIE without interception.
> A guest can enable IRQs on a page and keep the queue busy or resetting from
> another vCPU across the 100ms retry loop to hit vfio_ap_leak_aqic_resources().
> 
> That drops the VFIO pin (releasing RLIMIT_MEMLOCK) while taking a permanent
> folio reference and leaving the queue assigned.  The guest can repeat this
> on new folios to exhaust host RAM, and the leak survives VM teardown.
> 
> Unlike unmap_iova(), handle_pqap() does not need to unpin the NIB when
> ap_aqic() is busy or resetting; keeping the VFIO pin and returning the
> status lets the guest retry without leaking memory.
> 
> Even on the unmap_iova() path, polling for only 100ms (compared to
> VFIOAP_RESET_TIMEOUT of 2000ms) risks leaking a folio if a normal queue
> reset coincides with a DMA unmap.

Yes, this is likely valid. A very malicious guest could potentially 
abuse this code's behavior to force page leaks up to the size of guest 
memory. The fix is to not leak in the guest initiated disable path. We 
only need to free when the guest is going away, which happens in other 
code paths, so we're still covered if we skip this one. Will fix for v2.

On the `unmap_iova()` path: this can't simply return busy, because VFIO 
requires the page to be unpinned on a DMA unmap. The host-initiated 
unmap would have to coincide with a guest-initiated reset to trigger the 
problem case. However, quick testing on real hardware suggests a guest 
can keep a busy queue in reset-in-progress for much longer than the 
polling window, so a longer wait does not eliminate the issue, and it 
would increase `mdevs_lock` contention. That needs a more in-depth look. 
This patch still improves the situation: the same scenario previously 
risked host memory corruption (the queue writing to a freed page) and 
now results in a leaked page. I'd like to keep this patch and address 
the harder problem later.

