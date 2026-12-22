Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950581;
	b=JHprk8PlUcbto24lmy+HX4imA8CVrc+Nl/VFdlOwFD4ptHG2JM+L7y54LGdCLJ/QUD/F
	 98hRIy1IZISBdnKDqQwRBGdgfR+Xf4ahOLkOCxdpn1acHZzBpoil/gdntpN8m34JtMy84
	 dQ0v9+JUoLiGxLXQCjWV5wZ+weqlaQu7sGKcfQ9K7XVANEbHtXMEtJuCMHmm3B50Q8jX3
	 HZoyemkQX+JmpgJK/ZSw29DsVe6JouKXvlDOlXyMZ1/O7GX4Vy2OQIZfG2Df4zxmsobrs
	 mHYujZM1e8pgl+sNKRmlpKv+CDllU+WWtsbsioGvP7MHsWfEzYV7Hf4mlZ/I+54r6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wnyR8LZoEZ9D6vTDfk/sM4sJ0s2HNVZBSdt9/dcFOIY=;
	b=3Cl03mWnusKUpXWqjeDS/6V9t7vC8hfvjYLW1nMePNe3Lhjh45Guo5TNr6L1KFOWX6lH
	 EOhoBe2D6YxJ4aUFBl8PAY6iLTxCDharkB9yHhBNxYMjvvFx/ut5Yc/pkK3pxDfF/nbgU
	 8yO9RYgxxGbtLyVLFEvbstKxlueC8bdQGhxAUXbRpAKje76esGqjnHDfu4mRNBT5xXtBc
	 +LxU8shkO3Cx/5UtoD8cu3JbGO31j3MXiLbC61YbEi172VWcXXGFjC7muMhdteKghVKxa
	 bM0uvho8od4i4V98YfVQQi+MqFZlw0D1+N0Y+zilmQWriOJrl5dNN3V9QR9T1fMuoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="V6HIr/gM";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A84606A31A;
	Tue, 22 Dec 2026 14:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V6HIr/gM
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEUTva729298;
	Tue, 22 Dec 2026 14:43:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=wnyR8L
	ZoEZ9D6vTDfk/sM4sJ0s2HNVZBSdt9/dcFOIY=; b=V6HIr/gM+PydVWVSHfYx84
	mCLqK3cmEcSZg5+nmUDP/C5if8t1M1oldIsR5aBGer18u95ZxVlwyuxu/+f2mbOt
	ht1FbeAKX9X7wJ7lBlS2pgt5bif5goZK17x0tV8vj0Xx9HS9n+GhF8Bk0axtdX07
	P/0u0Gegz6ZyU4LKuAbpWSi4vppy7VZHtS2WG1ztdjFuJkOyV/sbQLlp9M/WFUFJ
	QTQA0JniPBUEvUXN9uKVOAkr59hlLhhZ2bhyUK2uJM4BiZrhhRYXhxFcEmEigLNF
	iQEp19CSd73acmFxxh6mwzz4YSq0bl4c7eeTZCapwaBIP4fN/0IYwVjensyyD+HQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmke61k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:42:59 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMEMxmT139191;
	Tue, 22 Dec 2026 14:42:59 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvh4yt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 14:42:59 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMEgvnT35520904
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 14:42:58 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B4A0958062;
	Tue, 22 Dec 2026 14:42:57 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF9575805A;
	Tue, 22 Dec 2026 14:42:56 +0000 (GMT)
Received: from [9.61.9.220] (unknown [9.61.9.220])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 14:42:56 +0000 (GMT)
Message-ID: <8dbc6a78-c23e-452b-94a7-b11f54e2cf98@linux.ibm.com>
Date: Tue, 22 Dec 2026 09:41:13 -0500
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
Subject: Re: [PATCH v5 2/7] s390/vfio-ap: Re-filter the shadow APCB when a
 guest is attached
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Anthony Krowiak <akrowiak@linux.ibm.com>,
        Jared Rossi <jrossi@linux.ibm.com>
References: <20261221195330.160808-1-jjherne@linux.ibm.com>
 <20261221195330.160808-3-jjherne@linux.ibm.com>
 <sashiko-outbox-283279@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-283279@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: lWoKrStfYucMtbQnSQP1aB_h5x1RAjeI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfXwlS+mJ31Vxc2
 3xm6pp67I6cv9m+8P8MkEfI2f50LzeGTzNRZrsY4EJRKo1lqygU9892KWaQsQfw6QGeV0QM/hMG
 VN3v/ELHbCkt0PPVEFgHJgY3zTgVAqI=
X-Proofpoint-ORIG-GUID: lWoKrStfYucMtbQnSQP1aB_h5x1RAjeI
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2a8c73 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=_zktLtGPTbP3E2KA:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=ZZqbbju4Wi-kdOzgiuoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX2/Axo4/QcnIX
 dC1GvVq7V8kCN6Oy95LEBrWS8KLF5eelMZLnyq8bx3HvIYhkvf00s/48VoqjyR4IRvuXEPsh9Jk
 8+lczwDXvfH1zOz594ShCA05HZ3sEaJsO+lH+Z67PcamiBQTHebaaMpiZDb7g8d12GI9m8XMlNm
 Nyl8iFoPLFSP66a0QoOWwp7jOn+xveBDRZqGAORJvdqY74hCO64HCHWbCkgJ12FSL+lNQBfaXsq
 42guwKCpsoUR4HWcJv5GSS3iL4Z7pY8k3g+UukUqbsAIh1pe5ZkM0ZiYt1zlxpeSILEjMiC2Nts
 X8U0ypm1H8pCAN3MhQyUWJMc1ZtbVg2USKR+yPg0OD7TIJPO8af390WUt9U2yVoA3v1ufbtoGB7
 Aw77jF/cFPvN1LuUyBmcyZE6MF7QK7aZulYD4kCaQYkNIwH0ANGbRpnLPf1gQQGb0kpDGgzbnZN
 7cxlaqwnaq/BcGoElng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220041



On 12/21/26 3:39 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] s390/vfio-ap: stale reset_status keeps recovered adapters
>    filtered out
> - [Low] s390/vfio-ap: shadow_apcb and guest_matrix stay stale after
>    unset_kvm()
> - [Low] s390/vfio-ap: second Fixes trailer cites 51dc562af09d instead of
>    70aeefe574cb
> --
> 
> commit b432a83865038a9affea7ffc4688a35a9ff435df
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
>> s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
>>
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
>> Fixes: 48cae940c31d ("s390/vfio-ap: refresh guest's APCB by filtering AP resources assigned to mdev")
>> Fixes: 51dc562af09d ("s390/vfio-ap: allow hot plug/unplug of AP devices when assigned/unassigned")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> Reviewed-by: Anthony Krowiak <akrowiak@linux.ibm.com>
>> Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
>> Reviewed-by: Matthew Rosato <mjrosato@linux.ibm.com>
> 
> [Severity: Low]
> Should the second Fixes tag be 70aeefe574cb ("s390/vfio-ap: reset queues
> after adapter/domain unassignment")?
> 
> Commit 51dc562af09d ("s390/vfio-ap: allow hot plug/unplug of AP devices when
> assigned/unassigned") only wrapped kvm_arch_crypto_set_masks() in
> vfio_ap_mdev_update_guest_apcb(); it did not add queue reset-status
> filtering to vfio_ap_mdev_filter_matrix().
> 
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index 10430b9446dbb..dfb3928d4dc2b 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
> 
> [ ... ]
> 

`70aeefe574cb` is the better Fixes tag. Changed for v6.

Christian & Alex, if you guys are reading, this is the only change for 
v6. I can either send a v6, or if you are ready, you can take v5 and 
update the fixes tag. Let me know what you prefer :)

>> @@ -1850,6 +1851,13 @@ static int vfio_ap_mdev_set_kvm(struct ap_matrix_mdev *matrix_mdev,
>>   		kvm->arch.crypto.pqap_hook = &matrix_mdev->pqap_hook;
>>   
>>   		matrix_mdev->kvm = kvm;
>> +		/*
>> +		 * The queue state may have changed since shadow_apcb was last
>> +		 * computed (e.g., a reset that was not confirmed when the
>> +		 * previous guest was torn down). Re-filter so a queue that is
>> +		 * not passable is never handed to this guest.
>> +		 */
>> +		vfio_ap_mdev_filter_matrix(matrix_mdev, apm_filtered);
>>   		vfio_ap_mdev_update_guest_apcb(matrix_mdev);
>>   		release_update_locks_for_kvm(kvm);
>>   	}
> 
> [Severity: Medium]
> Can this leave a recovered adapter filtered out of the next guest's APCB?
> 
> If an adapter is deconfigured or checkstopped during
> vfio_ap_mdev_unset_kvm(), q->reset_status records the error.  When the
> adapter later comes back online, ap_scan_domains() updates it in place
> without notifying vfio_ap, leaving q->reset_status stale.
> 
> Because _queue_passable() requires AP_RESPONSE_NORMAL,
> vfio_ap_mdev_filter_matrix() drops the recovered adapter here.  A later
> VFIO_DEVICE_RESET ioctl clears q->reset_status, but does not re-filter
> shadow_apcb or update the guest APCB, so the adapter stays hidden.
> 
> Retrying the reset on non-passable queues before filtering here would allow
> recovered adapters to be passed through.

Yes, this was an intentional decision. This will likely be improved in 
follow on work but the changes are being kept to a minimum here for stable.

> [Severity: Low]
> Should vfio_ap_mdev_unset_kvm() also re-filter shadow_apcb after
> vfio_ap_mdev_reset_queues()?
> 
> When a queue reset fails during teardown, delaying the re-filter until
> vfio_ap_mdev_set_kvm() leaves the unreset adapter in shadow_apcb while the
> mdev is detached.  Reading the guest_matrix sysfs attribute in that window
> then reports adapters that will not be passed through when a guest attaches.
> 

Yes, good find. This is a pre-existing issue not related to this patch. 
Fix deferred for follow on work.

