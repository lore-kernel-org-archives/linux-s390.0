Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344496;
	b=O9bVBboEFZYf4OszY3tcbz5anlYvB8AqxAhkHrNGZljr3F6cd6QHRvDlPbRe6t3dJ1ZO
	 JXA0p6QYhGaqlAxA6CHcROcTaRMY8hwda/OiPr4AqBPmQhmLqOxv7zZ1AEXlKAEytRiVC
	 GkOWD7Ih4ACpe9ZpIBEJU2EO2I6T0CswzNdr+pc54RtDbjtce4nMzupQdZaRGyhUnB/+M
	 1GBfNOTo1KhMY1vY66TSmgDzYBEfNL/DZf6RyeiRFhXr7NfvRWqPwVUnPNZsH6uY8O1kK
	 vsyeLG9k3hF/GlInD5NqXJfMTLkZPI4BDO/OQeM7mUndSa7laCkCL4LD1yKDdSsHgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+DVNpYza3ELpSnhGxT193yVXhzr54mTdOg5Bvf/mE5c=;
	b=zaSetUdFXhkX/CvN79yFMwnHqMXL4vJmSGIgdunCdw3oj2+5J6y0l2g2eJuqK8jnbJUW
	 vOv1nO4t9BhDmxetdK08tTNCA31afr2dTxl4jfcNoIZ2saUDLS7NE6CedtmajAbMQUB0I
	 O2LlmdR+8NU8ZIINTtx0qW3vwLOLPi/NeR/PiIfpCf4mTnxBcL7zHq/R/I7znb1CFzGPP
	 9qqhiygSwjmOB+ur/lJxE6dknx/5DBJvTGrMsT19hyVobCaafHCiDNMTvl1fEdDcnh5T2
	 JLnPrBx2tzkyO+DHlYZH4/IfQn4jlBaPFiNAFu/0DYn5Fmo7nM/K6zvX2u3OgIgp6Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QllTrSEk;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7C2606A327;
	Tue, 15 Dec 2026 14:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QllTrSEk
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0PM4607554;
	Tue, 15 Dec 2026 14:21:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+DVNpY
	za3ELpSnhGxT193yVXhzr54mTdOg5Bvf/mE5c=; b=QllTrSEkjFp87bC2MGIH7r
	daf1d7OW4BhVpupHzflovOEKGlY3xLWdukH9jnABStUBbhEFwJ/rszwl/DGfpBFE
	KXqJVjBtSi2Ux4vQT81nbEvEkmp3bcK8eGmg6TFNaoCdbaChzIZce3uu48IO+94g
	E9QvXnQ5NCOkzhMnCIalmJVFpvj+gPCY6o8+FIi2GbIyHAq6uEuRneAP9ZETuNXA
	uQX1TW6odWVwz1VWLVQLAc5f84h2Pps7zmO23SJOff04K4IXJWPhfyuiFlV9TVGf
	ECFkfv6kY/15JZpc6S7Y/e+LojwdNvr2fqDnOAZ1IOalfDSY4iVbmHwWwKipYvqg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbf630-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:34 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4Lrn1379055;
	Tue, 15 Dec 2026 14:21:34 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtghj84-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:21:34 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFELWGN7799478
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 14:21:32 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B15A058056;
	Tue, 15 Dec 2026 14:21:32 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 67D8B5805A;
	Tue, 15 Dec 2026 14:21:31 +0000 (GMT)
Received: from [9.61.55.191] (unknown [9.61.55.191])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 14:21:31 +0000 (GMT)
Message-ID: <b694f7c1-091c-4cc4-971f-16d348e9c781@linux.ibm.com>
Date: Tue, 15 Dec 2026 09:18:39 -0500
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
From: "Jason J. Herne" <jjherne@linux.ibm.com>
Subject: Re: [PATCH v3 3/7] s390/vfio-ap: bound the wait for queue reset
 verification
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Anthony Krowiak <akrowiak@linux.ibm.com>,
        Jared Rossi <jrossi@linux.ibm.com>
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-4-jjherne@linux.ibm.com>
 <sashiko-outbox-264413@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-264413@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: GFBQTCdy3l-yTE0F0NC6dSZWlrRl2sP8
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b214cee cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=SZTgAjRbwaVq7k_z1ewA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX8GLI9fi1tTKM
 i4q10yEK8ip32Dn9xQeCxvUBTi6pT+qWu95pFMZpQW+aPQdtexgJ5bst7VNWAX7yW9vOiISRDFI
 nKDxoIBAMfoDlzFGXT691NRYTZH9DBJ9W+cGbkn8LdxLa6wWP93eUFM0WIaORwsZ6g+et9dvAsm
 Fm1TG3gz8epH/HUXjMWFLiuA3bSe6P1cSpS5BhSQfPxR/9Jc2J/8VlWMobDe7dz52KECGo4bmBo
 YCIFNEP9kGPr4n/zWj9mtlcqQQ/8OnCOXYkNrUbkyE0YifNEhnnYXgLIoyrZ8KIKg582E0Vn0Rv
 qmwcCZqZOQlFZkwrC+eTr3E7CM8SLD1l6W+m/1UMjt8IXAoJ7fp7Grc189X1OXkR0gS67xA2+k2
 1/6McpNFhlR3vfu+Dbv6+yfb0YJp1Kjp6e0ktT1eQJveUYZXkB2GvK10JvRW3VvHpbzdwJViXc/
 gf9ksroL2cOaKpBuKzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX9NUvGBdBigjy
 U0uOVgsekTipnkdrN6o+/qBhO+MZIUQsGV6d4ZecGUXClMWxHu9V790ymjGSSWUq82Vii7JjxJ+
 fz6RutFCtYji2D5IfPKqPrjjFa8hQWY=
X-Proofpoint-GUID: GFBQTCdy3l-yTE0F0NC6dSZWlrRl2sP8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055



On 12/11/26 2:31 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] s390/vfio-ap: sie_page2 GISA freed while unreset queue may
>    still reference it
> - [Medium] s390/vfio-ap: apq_reset_check() overwrites failed retried
>    ZAPQ with NORMAL
> --
> 
> commit 38248c6e2c48304369e45fbc0e9dc274b6758226
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: bound the wait for queue reset verification
> 
> This commit adds a 2-second timeout to apq_reset_check() so queue reset
> verification does not spin indefinitely, leaving AQIC resources leaked and
> recording a non-zero status on timeout.
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index dfb3928d4dc2b..14c2d630d5930 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> 
> [ ... ]
> 
>> @@ -2002,6 +2003,30 @@ static void apq_reset_check(struct work_struct *reset_work)
>>   			vfio_ap_free_aqic_resources(q);
>>   			return;
>>   		}
>> +		if (ret == 0 &&
>> +		    q->reset_status.response_code != AP_RESPONSE_RESET_IN_PROGRESS &&
>> +		    q->reset_status.response_code != AP_RESPONSE_BUSY &&
>> +		    q->reset_status.response_code != AP_RESPONSE_STATE_CHANGE_IN_PROGRESS) {
>> +			/* Tapq rc is 0, and the last zapq was accepted. */
>> +			memcpy(&q->reset_status, &status, sizeof(status));
>> +			if (q->saved_isc != VFIO_AP_ISC_INVALID)
>> +				vfio_ap_free_aqic_resources(q);
>> +			return;
>> +		}
> 
> [Severity: Medium]
> Can this overwrite a failed retried ap_zapq() status with AP_RESPONSE_NORMAL
> and treat an unzeroized queue as reset?
> 
> The retried ap_zapq(q->apqn, 0) at the bottom of apq_reset_check() stores
> its raw status in q->reset_status without validation.  If it fails with a
> code outside the three excluded above (such as AP_RESPONSE_DECONFIGURED)
> and the next ap_tapq() returns AP_RESPONSE_NORMAL, this branch matches.
> 
> Previously, breaking out preserved the non-zero ZAPQ error so the queue
> stayed non-passable and callers returned -EIO.  Now the memcpy() overwrites
> q->reset_status with AP_RESPONSE_NORMAL, frees AQIC resources, and leaves
> the unzeroized queue passable to a guest.
> 
> Checking q->reset_status.response_code == AP_RESPONSE_NORMAL and validating
> the retried ap_zapq() status would prevent this.
>

Unlikely race, but yes, valid. zapq short-circuit logic will let me 
clean up this messy if statement, and the logic from 
vfio_ap_mdev_reset_queue() can be stuffed into a helper function used 
both here and after the zapq in vfio_ap_mdev_reset_queue().

Fixed for v4.

>> +		if (elapsed >= VFIOAP_RESET_TIMEOUT) {
>> +			/*
>> +			 * Reset timed out. The queue could still be active so
>> +			 * leak AQIC resources rather than risk wild DMA write.
>> +			 */
>> +			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: leaking NIB page to prevent host crash\n",
>> +					    AP_QID_CARD(q->apqn),
>> +					    AP_QID_QUEUE(q->apqn));
>> +			memcpy(&q->reset_status, &status, sizeof(status));
>> +			if (!q->reset_status.response_code)
>> +				/* Record BUSY status so queue is not passable. */
>> +				q->reset_status.response_code = AP_RESPONSE_BUSY;
>> +			return;
>> +		}
> 
> [Severity: High]
> Does timing out here allow kvm->arch.sie_page2 to be freed while the
> unreset AP queue still holds the physical address of its GISA?
> 
> In vfio_ap_irq_enable(), ap_aqic() programs both h_nib and aqic_gisa.gisa
> (from &kvm->arch.sie_page2->gisa).  On timeout, vfio_ap_mdev_unset_kvm()
> ignores the -EIO from vfio_ap_mdev_reset_queues(), clears matrix_mdev->kvm,
> and lets kvm_arch_destroy_vm() unconditionally kfree(kvm->arch.sie_page2).
> 
> A later interrupt from the active queue can DMA into that freed and reused
> host page.  If reused memory matches at the GISA IAM offset, hardware can
> link it onto the GIB alert list where process_gib_alert_list() dereferences
> container_of(gisa, struct sie_page2, gisa)->kvm.
> 
> This also contradicts the commit message's claim that resources are never
> freed for a queue whose reset is unconfirmed.
> 

Addressed in my reply to Sashiko's V1 comments.
