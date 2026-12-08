Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722502;
	b=jp8ptxnkbFb72+OqD27XaBxtUEMpdhgEPV9g8IikYe/DFmql8eo2hxOaKHEfBNc9HNBN
	 0+uWhxPMZiTygoZUr2D4KkDPqgIawfnJtU0HLxPqV4w7mbIOViISZaJ9QxFcL0Sj+xVqm
	 syiE/Um9sIFXotHWAmZ4TFnqpv7wso+ud80yRicSgrz9dxI+5lasyJjM3rWlgk2vrRUfs
	 FvC8O8YcMq2EvcKisy6LxHQeRLTYSsCD/ldrQGEHvgCXfIGx2XHpCkMXv/RNdiskOUmgh
	 ylvDQU8j3YCScLYMhz/jJSGpokgSfEviH8tdKDLT6UwsgBXyeXF3LtJsC8t1bMdehTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hewd5thodrOiXlPZam1GSswYXGsxeAqqMRbD7BDNF34=;
	b=0reBLnbSrSgJAIozCKdRGFHUmH2yqQSxsxBLQluLL6RAuY7W+PlGKYEGgxjCFfvD5tz8
	 bSmVfYhd8SJOGuPgCWn5jS4tYKwn+Gy2vfzbG0r01AEj8fPNSkO4af5iJwQedXsImzwQe
	 ZuPix2S9D4+oANnGw88DtK1JjdOsDl74XtAwmjeNvmp35aiZaJ4iBRcp1rOAnnWmjTJTO
	 Mi8yJeUJFoB5R9VVdnHgD4+2iMB9Yw8rPgMFXUZP3ieiYUdxda6h7m46fKJpDb5X1aqnU
	 7LuYv0nwUEGcsTwpbDvH9sMWbvM8kOi/DG59b16b7hYdoHcYOoPoQtOwXkLYtlUDB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gHjN32sq;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604CC606A32D;
	Tue,  8 Dec 2026 09:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gHjN32sq
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80KQd63602239;
	Tue, 8 Dec 2026 09:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=hewd5t
	hodrOiXlPZam1GSswYXGsxeAqqMRbD7BDNF34=; b=gHjN32sq1JEq9MTfiyYM3+
	vcITM/r8LUnbDuiOVhdQasWDHsXENKwtYax5s50N+wlwGGpaSu5zjuoFrtFodqFF
	DSeSz1pmUWkg2jv4IkH5dwMurcDA+AUcKZKSBK/JQKcYLHWFti0ziQPbGXu5C7eR
	hdMR/hsIAuT+XTlYTYtIDMWtcNUejUSvj6Sn464i2sLZKL9ckWM7qz1UOoUl1kuZ
	BGeHHKj8hXYW+5IIlOzizaaOrSydWW4elouqgjVY0xX3JdwnKHGlvLzfCncsOaMi
	i7UGHXX4Sc7viwyWqNa9rwIFGbWLXl8ZdZZJ6e99Frz9mLvvllh8/M6aCiNk6jsA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u9ss0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:35:00 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B883l1U1070779;
	Tue, 8 Dec 2026 09:34:59 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee2809ye-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:34:59 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89Yw3s44564888
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:34:58 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 92D295805D;
	Tue,  8 Dec 2026 09:34:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 703CA5805F;
	Tue,  8 Dec 2026 09:34:57 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:34:57 +0000 (GMT)
Message-ID: <2b09ad1d-b6b2-4a44-987a-7335a5b873da@linux.ibm.com>
Date: Tue, 8 Dec 2026 04:32:00 -0500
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
To: Anthony Krowiak <akrowiak@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, borntraeger@linux.ibm.com,
        agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com,
        jrossi@linux.ibm.com, stable@vger.kernel.org
References: <20261203214531.1395796-1-jjherne@linux.ibm.com>
 <20261203214531.1395796-3-jjherne@linux.ibm.com>
 <710e7d53-901d-4408-951d-5326e16d5bbc@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <710e7d53-901d-4408-951d-5326e16d5bbc@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX9DDJnDmVRSi5
 JBe1fPL+RnGjtLSmk4IXbd8qvYosA0dL+U3R46+v6zZNhmoA45Zt1Yf65PnW13FRzZtcMA7lkiE
 g65YlG9jX4jvfSAO3y7x3XDDd2Ii9dJCikcYGqAnR+UOvQKayS/ge0TfK9grfh/VS6Yw8itEd5J
 VPk74KjaBnnqmBMn7koR4itHw0zqvgR3++l6T6tELplzlZjZeC6pekjzC6FoCxhW/8Zl8uPPQ3/
 J0sKEZcqqYznRcDb1BWQWzct7bP0eO2lD14c1CMT7qmXTShGiRaqQtWFP62QSbT10dDrZwYeBgx
 5sdVSbpvnUSX/3GRpIII7eYXT0asfOneDqBhGanettavcaFDSqiSQNSemYwVESx+wSEbsgyZFlS
 Th+b7+s9Yv6DhHa2ggh0r8nyCqnbjKjORmsXT6TqKrHNV+HcTM9tRcXOnilUTGyNR/tbMKau20/
 JVdXvcEnFZV/MZR56Vw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17cf44 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=mk3XkH-4ZzsA5WXJ8zQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10
X-Proofpoint-GUID: 0kBwdk_HZyk0pqx-Hp25m0yUHx_wYX4u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX85tKot7coR6v
 iqwbdStk5I81RBfiQiJbrPHjl81kfAC5z7/nY1qJqwbj+cvqcWMxCjo1EZN82q9pGtTWxMb19S1
 EcVo+oIZX7DbrdpgaHIegAqEjzfeTNY=
X-Proofpoint-ORIG-GUID: 0kBwdk_HZyk0pqx-Hp25m0yUHx_wYX4u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030



On 12/4/26 1:12 PM, Anthony Krowiak wrote:
> 
> 
> On 12/3/26 4:45 PM, Jason J. Herne wrote:
>> apq_reset_check() TAPQ polls the queue until reset/zeroize is confirmed.
>> Commit dd174833e44e ("s390/vfio-ap: remove upper limit on wait for queue
>> reset to complete") removed the time limit, because the architecture
>> defines no upper bound for a RAPQ/ZAPQ and giving up early and freeing 
>> the
>> AQIC resources could let a still-active queue write to a reused NIB page.
>>
>> That left the loop with no exit if the reset never completes. This can
>> happen when TAPQ keeps returning a busy/reset-in-progress response, or
>> when the ZAPQ is repeatedly rejected with reset-in-progress or
>> state-change-in-progress (or the queue keeps reporting an asynchronous
>> association failure) and is reissued on every pass. The work item then
>> spins forever, and anything that flushes it, such as
>> vfio_ap_mdev_reset_queues() and vfio_ap_mdev_reset_qlist(), waits
>> forever with it.
>>
>> Give up after 2 seconds. A timeout does not confirm the queue was
>> reset, so do not free the AQIC resources, which leaks the pinned NIB page
>> rather than risk a write to memory that has been reused.
>> Record the last TAPQ status in q->reset_status, substituting
>> AP_RESPONSE_BUSY if it was AP_RESPONSE_NORMAL, so the queue is not
>> considered passable and the reset callers report -EIO.
>>
>> This keeps the original safety property (never free resources for a queue
>> whose reset is unconfirmed) while removing the hang.
>>
>> Fixes: dd174833e44e ("s390/vfio-ap: remove upper limit on wait for 
>> queue reset to complete")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>
>> ---
>>   drivers/s390/crypto/vfio_ap_ops.c | 15 +++++++++++++++
>>   1 file changed, 15 insertions(+)
>>
>> diff --git a/drivers/s390/crypto/vfio_ap_ops.c b/drivers/s390/crypto/ 
>> vfio_ap_ops.c
>> index 10430b9446db..fba6f256ce77 100644
>> --- a/drivers/s390/crypto/vfio_ap_ops.c
>> +++ b/drivers/s390/crypto/vfio_ap_ops.c
>> @@ -31,6 +31,7 @@
>>   #define AP_QUEUE_IN_USE "in use"
>>   #define AP_RESET_INTERVAL        20    /* Reset sleep interval 
>> (20ms)        */
>> +#define VFIOAP_RESET_TIMEOUT        2000    /* Max wait for reset to 
>> complete (2s)    */
>>   static int vfio_ap_mdev_reset_queues(struct ap_matrix_mdev 
>> *matrix_mdev);
>>   static int vfio_ap_mdev_reset_qlist(struct list_head *qlist);
>> @@ -1974,6 +1975,20 @@ static void apq_reset_check(struct work_struct 
>> *reset_work)
>>       q = container_of(reset_work, struct vfio_ap_queue, reset_work);
>>       memcpy(&status, &q->reset_status, sizeof(status));
> 
> I don't think this is necessary. In the initial call to the
> function as well as all succeeding calls, the status is obtained
> from the TAPQ call below.

I assume you're referring to the memcpy into status. You might be right. 
But this is patch context, and not part of anything I changed in this 
series, and not related to this fix.

>>       while (true) {
>> +        if (elapsed >= VFIOAP_RESET_TIMEOUT) {
>> +            /*
>> +             * Reset timed out. The queue could still be active so
>> +             * leak AQIC resources rather than risk wild DMA write.
>> +             */
>> +            pr_warn_ratelimited("Reset timed out for APQN %02x.%04x: 
>> leaking NIB page to prevent host crash\n",
>> +                        AP_QID_CARD(q->apqn),
>> +                        AP_QID_QUEUE(q->apqn));
> 
> Since this block will be entered only after a call to TAPQ followed by a
> call to apq_status_check(), we need to check the return code (ret)
> from apq_status_check() to see if it returned 0 which means the ZAPQ
> succeeded. If that is the case, then the AQIC resources can be freed and
> the status response code can be set to or left as 0.
>

This is the same problem Sashiko found. The case you're describing is a 
very small and unavoidable timing window. In the highly unlikely event 
the queue does not respond over several time spaced attempts to reset 
(meaning the hardware is broken, or so busy it's effectively hung) and 
then suddenly decides it's going to respond on that very last tapq, then 
  yes, we give up on it and leak the nib page. This could happen in 
theory, in practice it would be highly unlikely or even impossible. Even 
if we added extra code here to deal with it there is no guarantee that 
microseconds later the queue doesn't come back to life anyway, and we've 
still discarded the nib and effectively caged the queue.

>> +            memcpy(&q->reset_status, &status, sizeof(status));
> 
> !q->reset_status.response_code indicates the ZAPQ completed
> successfully. Of course, in patch 1/5, no verification was
> done to determine whether the ZAPQ completed; a response code of
> 0 only indicates that the reset was initiated. It's an asychronous
> instruction, so the following needs to be verified before we know
> that ZAPQ completed:
> 
> if (status->queue_empty && !status->replies_waiting &&
>      !status->irq_enabled && !status->async)
>      return 0;
> 
> Note also that you would have to check if the return code from
> TAPQ is -ENODEV in which case you can free AQIC resources.
> 
> By putting this timeout check before the TAPQ and
> apq_status_check() calls, you are going to have to duplicate
> some of the succeeding checks in side this block.

ZAPQ is async, I agree. TAPQ is not. Zapq must be followed up wth Tapq, 
and it already is. apq_reset_check skips the elapsed >= 
VFIOAP_RESET_TIMEOUT on the first time though, obviously. So it falls 
through to the subsequent status = ap_tapq().

The only case where a zapq result is directly examined without being 
followed up by a tapq is the AP_RESPONSE_RESET_IN_PROGRESS / 
AP_RESPONSE_BUSY / AP_RESPONSE_STATE_CHANGE_IN_PROGRESS case, but ONLY 
if that case also happens to land at the end of our reset timeout and we 
end up in the elapsed >= VFIOAP_RESET_TIMEOUT block at the top of the 
loop. When that happens, as I've stated earlier, we've already given up 
so we're not interested in one last really-final-this-time tapq. And 
even this case is handled correctly, we detect
!reset_status.response_code and set it to AP_RESPONSE_BUSY.

if (!q->reset_status.response_code)
     /* Record BUSY status so queue is not passable. */
     q->reset_status.response_code = AP_RESPONSE_BUSY;


On checking TAPQ return codes inside this 'we gave up' block: This is 
the same issue you raised above, just a different case. The same 
reasoning I gave applies. We've already decided to give up, there's no 
point in duplicating the code to shift the unavoidable window a few 
microseconds or milliseconds.
