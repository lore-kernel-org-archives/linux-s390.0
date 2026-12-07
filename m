Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722496;
	b=M8mZjDdGEOUdkIY+nqMPKIYq9PHJsi2ec7rF603l8DJAF2V0ldqR6Bo27yF2TVxEqSAo
	 +BbnlOd0httnsjnvXqJFdIlLr9V0u5bbKnVgJ+CZPMYRBfjtqCVYtKGyID9IGnODYfF2Z
	 iG4+fO2QwvMmzG2cUewQmANXVAtTgpaFXGrS7UtclFLqLnJLTmus94tk10j5xzg5mHrkP
	 fdP7CPTYvJMwO7bwgQoUwQvoMzHvLKfXkQTXBLbWwufkcldwx//KA7IaUSkSrnUPRvOOk
	 XkrnOZ9U0qHepV2jJQXJoVFeQxiTqF592kGwICHwMciQJGAHxuIGgRrcKXCr0TVA2+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gchTbwMrtAoz3O/ONNZDQyCxg4yTwHXho1Dc5kCPfLw=;
	b=ZY4VBiyBOkVOU3pmX7wDL+3qYt+fZBCUv+uiLZNU4V0Wcfvnknl7d3XVYX/G1VyXuwv+
	 985nLsyQttOlPTk7b3JWt7dTmpfCNP7yU4hu/ptY2zZgKlS2C+DkEtEYAG8BflDJJOB2D
	 iuefr1U6IUG4LJ91fBMbyK+uxrcar88rLPhNo/08WPFiO21gKTt1weonlhZwQ5gt3P532
	 ga0Ct6KPL0r9Ot47uqXS68S9XSoMKDe62UP5T1RL2vbTmxqt24Hz2UOhJoWo6ajPDKoD/
	 jjhpL9HhlJlrMVCqd4b6SrW33LL/VFd8uIa/jASG9T5iVcQ+PfDl7lTowmXtLWBBlzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZBXaS4Rs;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68824606A31D;
	Tue,  8 Dec 2026 09:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68824606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZBXaS4Rs
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUfgX1380947;
	Tue, 8 Dec 2026 09:34:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=gchTbw
	MrtAoz3O/ONNZDQyCxg4yTwHXho1Dc5kCPfLw=; b=ZBXaS4RsogFQiZpG0AVDNa
	9w6ydxDkyHIzqc1q5P5t0bMtNbCAYPJcG4CQFuu1yHyPYQeaxBghe7qnfD64eGdv
	yFBxwkHZpPloAt19VUAFtLPsV+C/HglXTpHVqEzPwApyt6fXOPbVaAFp30S5tDOQ
	VLZtvRAhXGUeR6hcWAfL92RlwQfQEmzA8/ePiDGR554SB4BCZYc8g3zsvGIIuLOl
	2gTVSPP7zQJjo0hofVUQfX8Skkh9Dy/IggIksr0TAiaqVJU2Yaei6gLOOI2Xm/Y6
	B/lnQMa75mBBdykqS8fkPxQeQY4J0wNSt5eVHFJ0qHi3hUtP2XMO67fZFNAmDtog
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qnfrx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:55 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88PT4F4102857;
	Tue, 8 Dec 2026 09:34:54 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9s6j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:54 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89YrYw18350682
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:34:53 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5B07758066;
	Tue,  8 Dec 2026 09:34:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B373258064;
	Tue,  8 Dec 2026 09:34:52 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:34:52 +0000 (GMT)
Message-ID: <82415f11-47cc-4931-8055-011f642ef9c4@linux.ibm.com>
Date: Mon, 7 Dec 2026 16:26:11 -0500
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
Subject: Re: [PATCH 1/5] s390/vfio-ap: Prevent passing unreset queues
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261203214531.1395796-1-jjherne@linux.ibm.com>
 <20261203214531.1395796-2-jjherne@linux.ibm.com>
 <sashiko-outbox-248730@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-248730@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: UvJWol09ht8rlafwLJiEK5PukyzLN-Fd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6jAfJDpoZR2q
 LTDDga2cjbgRjNUNRoHR67jlAj1N8sR7Nq7x0JTtZP6u5/dXe2YatPInIh4/Q2YqUDMLButChn3
 KeFaHk6seYQVXtIM1n+YSM+ez6VHTEME8U6Sr5Urj2S+Y9SjzA310XCTXM2zCyzldrgtqn3LHiO
 kLTkUJwb5O7I2qhABrGsIUWnjOAtgPU3T27JGdv+7MpeZ9/xsLJym+8fewUw8BiDgTBPR8IG8q9
 EoSVUjM83OY0tKtoHiBW3xTrwzPLXOJ5O58PrxB3THJILRbQ+54YA4IfxVa4hwteLgNeDSpT4YR
 Nn3l4pvCNRT9393BJGvFmrla6WNOnN/w9c4qo5ITHjwxedVXw1D7zQDUNubfmlleE6QkkTKs0fi
 Fzg5Q8sDHEzoywDadF1aZkVX37Q3rm9B/5DHk7vDuO42tjVSyGMXaWlVdQgRYoduRnz+0WErfTF
 466GmzMGh4rBNZFUtDg==
X-Proofpoint-ORIG-GUID: UvJWol09ht8rlafwLJiEK5PukyzLN-Fd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX1srqeF0+qqjt
 /GSlTnwvKDXaYtHgVJS9OHESJob2B4F8dMeouLMHXLEsuRT8hXkMnPPSY2+KOgKon9hdTME/iop
 MIpc4/0lQtNcn+ZKjcULNNyGsPpfFKY=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17cf3f cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=qIp3rI0knHDf7Ku3Ah0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030


On 12/3/26 5:08 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] s390/vfio-ap: _queue_passable() permanently blocks recovered
>    adapters
> - [Low] s390/vfio-ap: missing Fixes tag for commit 65e05ec252a9
> --
> 
> commit cac07ffe34091f7a1854821a6b6958aa7fdc8799
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
>> s390/vfio-ap: Prevent passing unreset queues
>>
>> vfio_ap_mdev_reset_queues() and _queue_passable() use q->reset_status
>> to decide whether a queue was reset and may be passed to a guest.
>> apq_reset_check() can leave the status from the initial ZAPQ (usually
>> AP_RESPONSE_NORMAL) in place when the reset is not confirmed, so an
>> unreset queue looks reset. Fix the cases where this happens:
>>
>>   - TAPQ returns an invalid response code (-EIO), or
>>     AP_RESPONSE_Q_NOT_AVAIL (-ENODEV, e.g. ZAPQ rc 00 then TAPQ rc 01):
>>     the worker returns without saving the TAPQ status. Save it. In the
>>     -EIO case the AQIC resources are still intentionally leaked, since
>>     it is unknown whether the queue can still write to the NIB. Not
>>     saving the status on -EIO predates the DECONFIGURED and
>>     CHECKSTOPPED handling below.
>>
>>   - AP_RESPONSE_DECONFIGURED and AP_RESPONSE_CHECKSTOPPED are treated
>>     as success by apq_status_check(), but neither confirms a zeroize:
>>     all status bits are zero for these codes and a checkstop resets the
>>     queue rather than zeroizing it. Return -ENODEV for them so the
>>     worker frees the AQIC resources (the queue can no longer write to
>>     the NIB) and saves the status.
>>
>> Make _queue_passable() accept only AP_RESPONSE_NORMAL, so deconfigured
>> and checkstopped queues are no longer passed to a guest. This drops
>> the earlier policy of passing such queues through to avoid possible
>> data leaks.
>>
>> Fixes: c51f8c6bb5c8 ("s390/vfio-ap: allow deconfigured queue to be passed through to a guest")
>> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue reset to complete")
>> Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on queue reset operation")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
> 
> [Severity: Low]
> Since this also fixes the -ENODEV path in apq_reset_check() returning
> without saving the TAPQ status for AP_RESPONSE_Q_NOT_AVAIL, should this
> include:
> 
>    Fixes: 65e05ec252a9 ("s390/vfio-ap: fix KVM GISC and page leak when queue removed from host config")
> 

git blame does indeed show that we've modified code added in 
65e05ec252a9. So it probably makes sense to add this one to the fixes 
list. I took the time to evaluate all the commits listed in the fixes 
list.  All had hits except `c51f8c6bb5c8`. I don't think we need this 
one so I'm dropping it.

>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/vfio_ap_ops.c
>> index 373ce574c4319..10430b9446dbb 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -694,8 +694,6 @@ static bool _queue_passable(struct vfio_ap_queue *q)
>>   
>>   	switch (q->reset_status.response_code) {
>>   	case AP_RESPONSE_NORMAL:
>> -	case AP_RESPONSE_DECONFIGURED:
>> -	case AP_RESPONSE_CHECKSTOPPED:
>>   		return true;
>>   	default:
>>   		return false;
> 
> [Severity: High]
> Can rejecting AP_RESPONSE_DECONFIGURED and AP_RESPONSE_CHECKSTOPPED here
> permanently block a recovered adapter from being passed to a guest?
> 
> If a queue reset runs while an adapter is deconfigured (for example in
> vfio_ap_mdev_unset_kvm()), q->reset_status records AP_RESPONSE_DECONFIGURED.
> When the adapter comes back online, ap_scan_domains() updates the ap_queue
> in place without re-probing it or triggering vfio_ap_on_cfg_changed().
> 
> Later assigning the adapter via assign_adapter_store() links the existing
> vfio_ap_queue without retrying a reset, so vfio_ap_mdev_filter_matrix() sees
> the stale status and clears the APID from shadow_apcb.apm.  Unassigning also
> skips the reset because the APID is already clear in shadow_apcb.apm.
> 
> The same happens after checkstop recovery, leaving a healthy adapter
> unusable for guests until the queue is manually unbound and rebound from
> vfio_ap.  Should vfio_ap retry resetting queues with a non-normal
> reset_status when linking or filtering them?

Yes, there is a window (or sequence of steps) in which queues can get 
"stuck" in an unusable state with respect to the vfio-ap driver when 
they otherwise would be usable. This is a small tradeoff made to protect 
against a potential sensitive data leak.

The queues are not permanently blocked, however, An unbind/rebind forces 
a reset path and unblocks the queues, assuming they can actually be 
reset. Part of the problem here is that the ap bus does not notify the 
vfio-ap driver when a queue bound to it leaves the deconfigured state. 
Such a change might be worth discussing, but is not suitable for a 
stable fix. The unbind/rebind is a proper workaround, not ideal, but I 
don't want to "bandaid" a fix and risk ending up with bigger problems. 
vfio-ap reset has proven to be a challenging set of operations. It 
likely needs a larger rethink/redesign. We'll defer that for later.

