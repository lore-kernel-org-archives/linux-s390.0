Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742873;
	b=tL5VjTVq+yYMF2dlKmCdtfVx6G0GTXb4AwyO3fWnUmBq4tp8FZ0Zhlz9NWtwE2Iay2tY
	 7TuDWZgWGmEMCcJ111uTnabK3upPBj+9P5UZeZTrEQpn/N5n7WfXaakmzA+Mu43u+9ALL
	 p6uj5JeyH9JVF1MQv4wBAxRVBPff2t1XSuyRmPzt5hdgKAW09lthGse/ltn3D81wEvPLq
	 YLWzzB25P6EinsoNGblWyebXGa9A5SkUI06FqPvMirnempVwMJJq4cZPCoxqv8KWNm/DM
	 FIezDsU+SsUQy/BtlCfuK1lYsruAqhe7v/Igq70/BBME2HItaihCnht+VDWaAs0nyQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=s7bN00NefI9GIYFjjcPxANFNLMAqs9aGr3ZSQVhxbZ8=;
	b=Wal9/Rme4+FUAxWMPfaclr3BuBo3Xc+PyEINgueDjb927DuluXuFi/3pY+3y5JlKIpCJ
	 HGVV+9jU5rZsWcDeEBUFcTCcl1zMnFlGbpxr4/soQI4ifXgiHCUtNlxY+0pSo68RO/MGz
	 /OZoczl/FiUO9EIZlWj4SQ0oSdM9ovuay9+SwyFuCXeJyEbL1qQeM1Iaqod2vdQsaEt8F
	 Wa5/X1pdQbzlpfkmF30uxe5FThbM607HbcjYY0gTSXEktogMkEh+9LBje35vSJaOJfeI1
	 5FfdmdsatS6kl6ZtozrJVevNtX3N1G+DOggiAlTJWVpEdtO9MD7iVNNS1XYKROtwk9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eTvOPtG5;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3DA606A31D;
	Tue,  8 Dec 2026 15:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eTvOPtG5
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F0HRr1144305;
	Tue, 8 Dec 2026 15:14:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=s7bN00
	NefI9GIYFjjcPxANFNLMAqs9aGr3ZSQVhxbZ8=; b=eTvOPtG5r4H0Bli76ncUQ+
	nMNyel/oreoe08dk/aqTw0g3xZ/Tx0Xl/UejFd9dg3JC9XxzMRYT/f9NUI9tNumR
	d4TnJMRVVOrfxKLP1rAGcVSFYFlPgMw+EKbL4R+LlZiwhGxXqRx3OGx28LaCsjfj
	F/WsvMOIuCB0d8kqZzoEAAo2PezqrdNdW9QEig3dePvxXayU2pDcoaZBVYI2wdCD
	RCfNWIaGZQw44pXSOir5b7hKl8rdwNZq8rE7TtuwWkqkVooQdnMs6yIR7BSYCOID
	G2pFA1Hu9Q6qSXXZbp3pi+zLJn8Rnz5odbRMCGXRytn55DvYCZl8xEnXcSLr3y/A
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qbc04-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:14:31 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnPbI1190674;
	Tue, 8 Dec 2026 15:14:31 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehas3u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:14:31 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8FETwl41419318
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:14:30 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CB4B358063;
	Tue,  8 Dec 2026 15:14:29 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5EEE15805D;
	Tue,  8 Dec 2026 15:14:29 +0000 (GMT)
Received: from [9.61.155.85] (unknown [9.61.155.85])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 15:14:29 +0000 (GMT)
Message-ID: <9d432ea3-0c26-4867-bacb-1c955318a573@linux.ibm.com>
Date: Tue, 8 Dec 2026 10:03:58 -0500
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
Subject: Re: [PATCH v2 1/7] s390/vfio-ap: Prevent passing unreset queues
To: sashiko-reviews@lists.linux.dev, linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-2-jjherne@linux.ibm.com>
 <sashiko-outbox-256244@kernel.org>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <sashiko-outbox-256244@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ieQrDcRtt_ydq3SjSPdJ8seRSP_CGupL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX0OCqSoe4a7fU
 UQt7nUTHr5ubZRL6NpAE2zx3Cy23+kdzoVEbYZ0Efd444DJ8pMr51w9QsxQo0VRqTFupDB1Cxqf
 mfxPKnokt0WMX3DK0UajvOGmK42rdoa0JZk10EwWB1TXnXaJAt6faxu7tZyY8s1kXZuhMi1XpDi
 HByliHGQFvLyDC/2Cx0eKrV/zz+rM1GkuaeKm8EK9EXqkRJ1n1grEOCAnJrulvBOu1Icbq+HelD
 rwi43v6FxkSDbouOkdr/tGaOmxdH5ItaE+apWMQWpr7nDmp1wnP5NXW2nJMHcDcdQnum4Xrc/CQ
 b7keRRK8R2nUwgAbAeFAm4uEHoB+WjNMcHQsqQhlMckhjYZ7Fw7ZHP/xjXIb8LtLYu7/ZjG5wfi
 I6zZi49x1HwuCyLVPE53iNV7KF5qzZSwetdzrF0WZnsrTqLU7c/GA2nsKBCqqTvgSV9hSf4IgTc
 3HKmcYUL/vfE7Ta6LeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX7i0MFRoLbtL0
 0VCQD8vq+Z+l3at/o2Yeo303SWsrpzoi+lgHTLfV4Y5IgbArhCs9wuh2civTQ7M/YmQzPMuPqu5
 mSEW7A0rR3++Zl7YJNuYTHy2LOhKE/E=
X-Proofpoint-GUID: ieQrDcRtt_ydq3SjSPdJ8seRSP_CGupL
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b181ed7 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=ND0dmIwaj0-3fwlc02EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080052

On 12/8/26 5:59 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] s390/vfio-ap: vfio_ap_mdev_probe_queue() marks unreset queues
>    passable
> --
> 
> commit 44709d1c3f360eed8a3bd55da732ccf2868fc6de
> Author: Jason J. Herne <jjherne@linux.ibm.com>
> 
> s390/vfio-ap: Prevent passing unreset queues
> 
> This commit saves failing TAPQ statuses in apq_reset_check(), returns -ENODEV
> for deconfigured and checkstopped queues in apq_status_check(), and restricts
> _queue_passable() to AP_RESPONSE_NORMAL.
> 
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
> [Severity: Medium]
> Does relying on q->reset_status in _queue_passable() still allow unreset,
> deconfigured, or checkstopped queues to be passed to a guest?
> vfio_ap_mdev_probe_queue() runs memset(&q->reset_status, 0, ...), setting
> response_code to AP_RESPONSE_NORMAL without confirming a reset.
> 
> If a queue that failed reset is unbound and rebound,
> vfio_ap_mdev_remove_queue() frees q and discards the failed status, and
> ap_queue_remove() issues an unchecked ap_zapq() without TAPQ confirmation.
> Rebinding then zeros q->reset_status and passes the unreset queue to a guest.
> 
> Newly probed deconfigured or checkstopped queues from ap_scan_domains(), and
> queues moved from zcrypt via apmask/aqmask, also start with a zeroed
> q->reset_status without confirmed zeroization.
> 
> Queues that become deconfigured or checkstopped after an earlier reset also
> keep a stale AP_RESPONSE_NORMAL, since ap_scan_domains() updates aq->config
> and aq->chkstop in place without notifying vfio_ap.
> 
> Should vfio_ap_mdev_probe_queue() reset and verify the queue, recording the
> actual reset_status, before linking and filtering it?

This is a known issue unrelated to this patch. It will get fixed in 
follow-on work.

