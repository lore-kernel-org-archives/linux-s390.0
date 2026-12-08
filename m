Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722501;
	b=DklExInYI/W3ce73jzb5BJ/3wX8P/9ykPl6orQGBzXX2BwFT6KhYeVuY4wiMKqyCVh4s
	 qk5LeMLGIqAVU5Q/rcgra0VfIKhj3n+T6Ql89jAbeEV7XQUatyqLHW9qt+JUys9e4VIKQ
	 cu/xE1CWRSMfDIByAYS2As2RXS+yEr9k/ZNMOSI7co4+f5+GADieiVThsQbcXWkHmrs9b
	 zHr8mPvxPMJTw6D/j9tLXSu8YBBfTMQ0JXgwFfJZlOl7wiX0Wfy+hmZtNYCz9rg2TJw/l
	 b48axIEV4MzuI5CeDVGQKGkEitHJLn6FURuJ7RyQie/jT4Phd4bnPz6i7usUVUEwvww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=46JYhwNmAmM1KxzvgGUNowxc5kVgrDEiWKIBYWOPE5E=;
	b=f/Bih2nV+jfwc5fjINBQMcvTGxIBvRNzyqkQ+GPwGJyaR0WwZiMOwhn/F2GoQp2E8/+L
	 VcKFURVmXd+mOUeJpkF7GlS9ZhCfMsfpcqz3i7ZGVtrH+XwAR/qlr+zQixy0NRDRwQglx
	 9+hlf8ZqBjBj8fgtoBGD/LGXWpmx5Cx3FizFI6C9b+fqtDjYA8EYzoCWTOaU/oXx/sIsZ
	 y4G3H+VMqAh1ieCPuzTb25NyE0WB4hOlmLo+QXbuCra9DuaThouNMZxhts5A6H0H5gaGR
	 yA5wBRJ87tMeAbN6j9NiOfhSxJRSUciVD/Sfaqvne0DjF05gpkQQKUBnNKhf324oX5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mw6v7CAZ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5758B606A31D;
	Tue,  8 Dec 2026 09:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5758B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mw6v7CAZ
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80KDGk3601630;
	Tue, 8 Dec 2026 09:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=46JYhw
	NmAmM1KxzvgGUNowxc5kVgrDEiWKIBYWOPE5E=; b=mw6v7CAZ+eEt5YzPdU6NO1
	5ZqPEhT+ncmYlBIt5MS9Nu75hR6ixBJmlYb9O44M7IFiPKhb0C6I0vR10CPXSWKl
	pikU+Xgc5VsvHwZQfZ07hhDuFsWVC12PKe0M/1hicHMiTSyiuBiMFRYTuUpOjtVN
	+AfrjL8yMqcWjt4Z+nI4sQKZkIxrbttUGa5e+HMkSOPlflx4w3Bpj0P4GemS9xvC
	IVC7xLHypJoRp4XZ8jm/1pUrHhtciOsl/Lg4iuSm0e/CoMGmbXZb7yr/cqU2Q4Fe
	2z+yjcxM2WWjvqnhrVc4p9pHfwcbnM6nxMnO9sU4erSw4yCwHxg7oPNp5Kdx2h0g
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u9srt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:58 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88fN2G4102899;
	Tue, 8 Dec 2026 09:34:58 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9s73-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89YvxM19202676
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:34:57 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 41B695805A;
	Tue,  8 Dec 2026 09:34:57 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1CBAE5805F;
	Tue,  8 Dec 2026 09:34:56 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:34:55 +0000 (GMT)
Message-ID: <28b58095-d245-4de2-b484-ec0c17ed6774@linux.ibm.com>
Date: Tue, 8 Dec 2026 04:27:13 -0500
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
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261203214531.1395796-1-jjherne@linux.ibm.com>
 <20261203214531.1395796-2-jjherne@linux.ibm.com>
 <02965a4e-980a-408e-b3f0-2cbe9157870e@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <02965a4e-980a-408e-b3f0-2cbe9157870e@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6vjUJ2gdm7nk
 fKTaVouXm/PtC3BecM0LJhQDYiCgm50SKFxWj3iBHJnhUzh1ahMvXy4LXMTEiyo6yhxo5x76zJ2
 /4/f9AGMJgU/0WtXNWknjEh+ZEx4nInHKulJ7gp+J12kLcvz5wxdsUNcLwbOFRSDiw4yxQK0376
 hRK6THlVe4TI5dQLVj2H4XjYd0SCd8XkijYN5qPKigvhgGl4tlfw7YAMjZYvrX9KzBkPtSjEp+k
 GUtMzou760Gakw2E8+FYNwN2DhKxstafl2XIwXcI4NVkhAgJ4geQanjV3zTM+Vs6Zj1beIXDsAV
 tGE1nS6JPTlPerldXKwffSwfT+GOi5YaC/4U8OJ/X/q5vZ3U1olsMiOJ78ax3pflcvWQb9MWTAX
 fvP0S2XoX34Lau5/bXyQZoN0XO/l1CDAFlJfg+PA9EAixxJVtOxtxe0ykmzXAqV0KeczceBSPz+
 pNpftDqILNcB7FCFU0A==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17cf42 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=Ag9QWdS2puGbF6dvp5YA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 5xrh9_FMYkTg1ceZLkn9ec6IdQvrT0CD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX/ulgfzUbAtJl
 S2jIE0K+nsSdYMyCyYrwbAd5BXwDAbPpaOlwF6l4LXw/8EP9jyW6+ICEyJW+/w9bdMeLx65j2dg
 1/H3rnqh54z5WjqzBW8Mys5FKVlzKEs=
X-Proofpoint-ORIG-GUID: 5xrh9_FMYkTg1ceZLkn9ec6IdQvrT0CD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 12/4/26 12:08 PM, Anthony Krowiak wrote:
> 
> 
> On 12/3/26 4:45 PM, Jason J. Herne wrote:
>> vfio_ap_mdev_reset_queues() and _queue_passable() use q->reset_status
>> to decide whether a queue was reset and may be passed to a guest.
>> apq_reset_check() can leave the status from the initial ZAPQ (usually
>> AP_RESPONSE_NORMAL) in place when the reset is not confirmed, so an
>> unreset queue looks reset. Fix the cases where this happens:
>>
>>   - TAPQ returns an invalid response code (-EIO), or
>>     AP_RESPONSE_Q_NOT_AVAIL (-ENODEV, e.g. ZAPQ rc 00 then TAPQ rc 01):
>>     the worker returns without saving the TAPQ status. Save it. In the
>>     -EIO case the AQIC resources are still intentionally leaked, since
>>     it is unknown whether the queue can still write to the NIB. Not
>>     saving the status on -EIO predates the DECONFIGURED and
>>     CHECKSTOPPED handling below.
>>
>>   - AP_RESPONSE_DECONFIGURED and AP_RESPONSE_CHECKSTOPPED are treated
>>     as success by apq_status_check(), but neither confirms a zeroize:
>>     all status bits are zero for these codes and a checkstop resets the
>>     queue rather than zeroizing it. Return -ENODEV for them so the
>>     worker frees the AQIC resources (the queue can no longer write to
>>     the NIB) and saves the status.
>>
>> Make _queue_passable() accept only AP_RESPONSE_NORMAL, so deconfigured
>> and checkstopped queues are no longer passed to a guest. This drops
>> the earlier policy of passing such queues through to avoid possible
>> data leaks.
>>
>> Fixes: c51f8c6bb5c8 ("s390/vfio-ap: allow deconfigured queue to be 
>> passed through to a guest")
>> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for 
>> queue reset to complete")
>> Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on 
>> queue reset operation")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c | 27 +++++++++++++++++++++++----
>>   1 file changed, 23 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/ 
>> vfio_ap_ops.c
>> index 373ce574c431..10430b9446db 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -694,8 +694,6 @@ static bool _queue_passable(struct vfio_ap_queue *q)
>>       switch (q->reset_status.response_code) {
>>       case AP_RESPONSE_NORMAL:
>> -    case AP_RESPONSE_DECONFIGURED:
>> -    case AP_RESPONSE_CHECKSTOPPED:
> 
> This doesn't take into account that the status of the queue could have
> changed since the last reset; for example, the queue could have been
> deconfigured via the HMC/SE or the sysfs config interface for a crypto
> card, or something could have occurred - e.g., a hardware failure - that
> moved the queue status to check stop state. The previous patch for this
> execute PQAP-TAPQ to verify that hasn't happened.
> 

Sure, but even if the status changed back, we cannot be sure the queue 
has been properly zeroed. We cannot pass it through to the guest without 
going through reset processing.
The queues are not permanently blocked. An unbind/rebind forces a reset 
path and unblocks the queues. The unbind/rebind is a proper workaround, 
not ideal, but I don't want to bandaid a fix and risk ending up with 
bigger problems. vfio-ap reset has proven to be a challenging set of 
operations. It likely needs a larger rethink/redesign. We'll defer that 
for later.

>>           return true;
>>       default:
>>           return false;
>> @@ -1927,9 +1925,20 @@ static int apq_status_check(int apqn, struct 
>> ap_queue_status *status)
>>   {
>>       switch (status->response_code) {
>>       case AP_RESPONSE_NORMAL:
>> +        /* TAPQ => AP_RESPONSE_NORMAL means reset/zero complete. */
>> +        return 0;
> 
> What is your reasoning for removing this:
> /*
>   * This response code only indicates that the PQAP(ZAPQ) has
>   * been initiated. The following bit settings in the status
>   * returned from TAPQ must be verified to confirm that the
>   * asynchronous portion of the queue zeroization has completed.
>   */
> if (status->queue_empty && !status->replies_waiting &&
>      !status->irq_enabled && !status->async)
>      return 0;
> 
> /* Async zeroization still in progress; keep waiting */
> return -EBUSY;
> 

For context: Anthony is referring to code I did not reuse from a 
previous attempt to fix several issues:
https://lore.kernel.org/linux-s390/20260929121837.2715710-2-akrowiak@linux.ibm.com/

TAPQ RC = 0 is our indication that reset is complete. TAPQ is not 
asynchronous. The three bits do get modified by the reset process but 
they are not the indicator of reset, nor do they need to be verified.

Per the architecture (page 27 : 2-1) ZAPQ "initiates an asynchronous 
process that completes independent of completion of the ZAPQ" so ZAPQ RC 
00 only means the zeroize has started. While it has not completed, any 
AP instruction returns RC 02 with a zeroed status (page 29 : 2-3). (page 
68 : programming note 6) TAPQ "may be subsequently used to confirm when 
the AP-queue status is changed". So TAPQ RC 00 after a ZAPQ indicates 
completion, and extra E/R/I/A checks are unnecessary.

This matches the base AP bus: `ap_sm_reset() / ap_sm_reset_wait()` where 
the code goes from a RAPQ (which is just a ZAPQ without the data 
clearing) to a TAPQ immediately, and on TAPQ response code 0, the code 
treats the queue as reset. It does not check any of these bits.

