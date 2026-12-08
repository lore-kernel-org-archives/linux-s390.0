Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722497;
	b=FkVZduM3ALmRRnwyGwEaVRDxB3rSa/Hb7WZlovZBHV0M5WCL5ALr8U3XUxFpPpkCuKyf
	 2LE982+Y5RpmaL2EAGvsoIeLz8pEzfnhZdwmwbu6Gte4vAmZU17Rkb4ja/aeHjuLk947a
	 FwXtZdbQzwXp0/3gxkXXsOD6OVU7jcfropY8LlX2PVHWoMvxDEcUqsx88YZTPk/cubXP2
	 GP3Zn1AUvntRZEJMfaM0skQlzeo1RURScEJJsjcMfYH0tIAjrt21eQpck5V0WpKH2Ywu3
	 v/GBldMICgM5cxEortMBHNMndONpE8fu5fz9JZhJL37xS9Y+FeB4RvJGWldx+0oQFOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K3MS2hPftjpMafVJRvbKLWO2nY342b9j8RQo7rWlZi4=;
	b=GJ894K4Kiv1hUs+unbVkDDjCddYQwHSefjg8Ql7iNnHYscY8XJ4LHa1t65kbRSQifK7O
	 pwW5NlE38Y8hYFY2rR8e38zgdatCV5bKba9PlNTBMUK0r16/4om5W7D4k8S5TeIKbkcBF
	 yT56R5wXSSWv6algKWYW2wxvYQeSmnQ2fpRpH3Thkt8bdzG9s08TiOjJ2kBWhInUTrhFR
	 Lxeq4SEy6yV9MZzh9wk4HHSzQ5n113aZtyOv34L0kS936RuFwuQFNZcCN00GMEvba0001
	 JwHz9qqppduitRuAvioXqGa+6vIrbJ0IZBW0K+S6ylTBczD45Db8nf/sSQCv80O0pzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BeImyGtz;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0A1606A31D;
	Tue,  8 Dec 2026 09:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BeImyGtz
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUlje3167995;
	Tue, 8 Dec 2026 09:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=K3MS2h
	PftjpMafVJRvbKLWO2nY342b9j8RQo7rWlZi4=; b=BeImyGtzltVSsrX4TdC5oN
	n1R1eChGpCtvoDBoAMp2/Pi4kuz9N6GC8Ly226QF6tNCPWMU2x9DQ7Qhk1MSMJk9
	zd55eTjBG/kBZAOarWUjq4PMOSeXxXc/twOj2sAkZ/S4+fbC/LI8pDl2uMdke8+F
	G4HWKzR24TFMETCe0T9jBr7bf/WC/FWs4oSdukQVuAYehO1UHtsM2whJl0ioLszN
	a9TDzJmwDcFxz+WYmF4Yj6YgNNIpnR/GUY94xPoKYU5usz9+LimJCOhEIrjRUi0L
	AZ4VifKamplGiAN/tIv3/4R91HhSQHzqxaOnzsnXJYYffLCMpU7nUMWYIX/lPpXw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca435j30-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88fN2F4102899;
	Tue, 8 Dec 2026 09:34:55 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9s6t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89Y1DI3080758
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:34:01 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 37DE258054;
	Tue,  8 Dec 2026 09:34:54 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 917CD58064;
	Tue,  8 Dec 2026 09:34:53 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:34:53 +0000 (GMT)
Message-ID: <c3d4c368-4e9b-4580-9fae-4680d12fafdb@linux.ibm.com>
Date: Tue, 8 Dec 2026 04:18:09 -0500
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
Subject: Re: [PATCH 2/5] s390/vfio-ap: bound the wait for queue reset
 verification
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261203214531.1395796-1-jjherne@linux.ibm.com>
 <20261203214531.1395796-3-jjherne@linux.ibm.com>
 <sashiko-outbox-248731@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-248731@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX67Ar07Y2z++x
 ij4Hd1x5ty8+mp7bl/GvCodrPz7/V0t+M0tw1srrOTw+t+dW5MObzoUsu8He/j2tO8Y4ChoFI9O
 36PoInIeSC/+GHtok1Ux++wPT5EA2PhHy0v5KYoCTV5L1pCg0OKfPl/LkkfJJT8rPZk8wfjckP7
 eIvpRjLKl4jtylEBpUD18YB9LBJbnWJYY4/Uyy7Ae7C0Q0qKdY0r+kBw2wfU8vI3NgmYbfhz56E
 c8saTrRas3M4wh56YDCA/4yQ/uDS+x/oVw3pHCypWEK2GYETbSRb5X/+0DLoWQjG7La3/nrP0/6
 0ozPqwDACGoLf4WqnJByS+B4Bi8SFVK3h5a9wqQgRx20H1zTZYBxYE0GJr9XNJlHUeBcAGpVneO
 eMmDpE/X6QFdhY15mL6/hlBKiRy+7PysyKdN7Axdi/ZMNN2U8fxecuD0TX8CSaWKVl9dgkKJlPv
 MdvM5K9/HSLclJLj7KQ==
X-Proofpoint-GUID: How0fFf8Z3pDGy3C5Tu8I8O-vnUjsZ3u
X-Proofpoint-ORIG-GUID: How0fFf8Z3pDGy3C5Tu8I8O-vnUjsZ3u
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b17cf40 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=KU0iNalspWqjEM-TpOIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2o9xoN6jaRBA
 mC3H595c2tcriOFcOYWOFGMWCmx5TDRnJro7gysdZO/Tckm85rqNtVIbjSNqybi+7m+rr7u7Oe3
 75C95o5oIeNjgZC5KtU33YwzOcSTSJc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030



On 12/3/26 5:08 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] s390/vfio-ap: timed-out unreset queue still passed to next
>    guest
> - [High] s390/vfio-ap: sie_page2 GISA freed while unreset queue still
>    references it
> - [Low] s390/vfio-ap: final ap_zapq() retry leaks NIB on non-operational
>    status
> --
> 
> commit b0dd58c5d0782ca7241d08c5695985f4c6e563d9
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: bound the wait for queue reset verification
> 
> This commit adds a 2-second timeout to apq_reset_check() so that
> verification of an AP queue reset does not loop indefinitely, leaking
> AQIC resources and recording a non-zero reset_status on timeout.
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index 10430b9446dbb..fba6f256ce77a 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> 
> [ ... ]
> 
>> @@ -1974,6 +1975,20 @@ static void apq_reset_check(struct work_struct *reset_work)
>>   	q = container_of(reset_work, struct vfio_ap_queue, reset_work);
>>   	memcpy(&status, &q->reset_status, sizeof(status));
>>   	while (true) {
>> +		if (elapsed >= VFIOAP_RESET_TIMEOUT) {
> 
> [Severity: Low]
> Can this timeout check leak the NIB page if the final ap_zapq() retry
> returns a non-operational status?
> 
> When elapsed reaches VFIOAP_RESET_TIMEOUT, the ap_zapq() retry path
> continues straight into this check without inspecting
> status.response_code.
> 
> If that ap_zapq() returned AP_RESPONSE_DECONFIGURED,
> AP_RESPONSE_CHECKSTOPPED, or AP_RESPONSE_Q_NOT_AVAIL, this logs a
> spurious timeout warning and leaks the NIB page instead of freeing AQIC
> resources via the -ENODEV path.
> 

In 'theory', sure. We just tried many times to reset the queue and the 
hardware keeps telling us "I'm busy" or  "I can't do it." At some point 
we have to give up. Regardless of whether we perform this one last zapq 
and status check, the status could switch to non-operational at that 
exact moment, in which case we leaked the nib page unnecessarily. The 
chances of that happening are slim to none, and it is impossible to predict.

>> +			/*
>> +			 * Reset timed out. The queue could still be active so
>> +			 * leak AQIC resources rather than risk wild DMA write.
>> +			 */
>> +			pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: leaking NIB page to prevent host crash\n",
>> +					    AP_QID_CARD(q->apqn),
>> +					    AP_QID_QUEUE(q->apqn));
> 
> [Severity: High]
> What prevents the unreset AP queue from writing to a freed GISA page
> after VM teardown?
> 
> vfio_ap_irq_enable() programs the queue hardware with both h_nib and the
> physical address of kvm->arch.sie_page2->gisa via ap_aqic().  When this
> timeout lets vfio_ap_mdev_unset_kvm() return, KVM proceeds to
> kvm_arch_destroy_vm() and calls kfree(kvm->arch.sie_page2).
> 
> If the still-active queue later raises an interrupt, hardware can write
> to the freed and reused host kernel page, causing host memory
> corruption.  (Because saved_isc is not unregistered here, this also
> triggers WARN(gi->alert.mask != 0x00) in kvm_s390_gisa_destroy().)

Yes, this is valid. And it needs a fix.

The GISA is part of `kvm->arch.sie_page2`, whose lifecycle belongs 
entirely to KVM core and is shared across the entire VM (including STFLE 
facilities, CRYCB, and PCI interrupts). This complicates things...

The astute reader will notice that the very next patch in this series 
tackles this same issue for the guest NIB page. Unlike guest NIB pages 
(which `vfio_ap` owns, pins, and can safely leak on timeout to prevent 
`vfio_iommu_type1` panics and guest memory reuse), `vfio_ap` cannot 
unilaterally alter or leak `sie_page2` without cross-subsystem KVM 
infrastructure.

Bounding the reset wait to 2 seconds resolves the unkillable VM hang 
introduced by `dd174833e44e`. If hardware remains unresponsive across 
the entire timeout, preventing late GISA stores would require KVM-level 
GISA lifecycle changes, which is way outside the scope of this fix.

Thankfully, this sequence of events should be insanely rare, or even 
impossible. We'll want to fix it anyway, but in the meantime, I would 
argue that this patch is an improvement in the (again, very rare) case 
where a queue cannot be reset.

If anyone strongly disagrees, I'd consider dropping this patch. The 
tradeoff is a potential host process hang & unkillable guest. But 
honestly, if we get to this point I'm guessing the system has pretty big 
problems anyway. If the hardware is failing resets, the building is on 
fire. We're just trying to keep the lights on as long as possible... :)

>> +			memcpy(&q->reset_status, &status, sizeof(status));
>> +			if (!q->reset_status.response_code)
>> +				/* Record BUSY status so queue is not passable. */
>> +				q->reset_status.response_code = AP_RESPONSE_BUSY;
>> +			return;
>> +		}
> 
> [Severity: High]
> Does recording a non-zero reset_status actually prevent the unreset
> queue from being passed to the next guest?
> 
> _queue_passable() is only checked inside vfio_ap_mdev_filter_matrix(),
> which is not called when detaching or attaching a guest.  During VM
> teardown, vfio_ap_mdev_unset_kvm() ignores the -EIO return from
> vfio_ap_mdev_reset_queues() and leaves matrix_mdev->shadow_apcb intact.
> 
> When another guest later opens the same mdev, vfio_ap_mdev_set_kvm()
> calls vfio_ap_mdev_update_guest_apcb() directly with that stale
> shadow_apcb.  The new guest then gets access to the unreset, unzeroized
> queue, breaking guest-to-guest isolation.

Yes, good find. V2 will have a new patch to handle this situation.

