Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619453;
	b=tIbZJxfsR/mO0wyPy/RurWCpvqiIUSCCwJtvVRtFxhBxNmcFtYe6Fcz+hgXYK/is2yO8
	 p9M/KTr0NO5JYQVIyRaM+IfAQAY10U9L9Yqq/mvooG2OjtcUsg9MTlEoBB8kHr4DeEq04
	 ZtrlSGHBm9iaR01KvGaLEnJo+QKysmLVQEtMe/sROoQgAnGCMK5wkhTcI2xg8vB5NAHg0
	 swpOgyZ3es9+b4BoEaleNl8MCuQA4kPfKlTh59VjtxaY8WErLCePbmhd/xvHugz8xNQMM
	 bKXItcpX0rr7ajNdylxd2lm4CB+F3YtXiXuWt2eW8u6LIdEML/3dWrz8G87RLfPnbKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VG+ph1Z6R6hWSdopnxQcX+6oBH6Jr4kpLVbb62hniCU=;
	b=a+2JZSV7wWCVjsCnV9QPxfhs5MQVNXFlUBu7MR1TKORHRPmeTkrQng7Xs0VP9NuIbCLG
	 Bwj6P57ZB8F1i111TO1eQi5tqlI0pKJiQDwp5rsPj6/fg9yKw2rawdTA8JCiL38MN0v5a
	 xIpZIbvbNpsP/yth9h6vQzC9LwgUTZiNOdpIVtEis8NpSczlJ7ihWiI3fgdw5mcHQABzl
	 Cxv4QTGhoNbPhKN9sSMy0jbv6UbVXn2d4joo4xbxhEKQKEDxtZ+TlFY/IMH/emToafx8l
	 6t3bnb85C3m8K+yh/c98E/r93cBMiV4fjA8teODlwwyOp2Je8aOjMfBv+w798mQzcNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qGkQkqmQ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672B4606A31F;
	Wed, 30 Dec 2026 08:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qGkQkqmQ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU70Gl2163270;
	Wed, 30 Dec 2026 08:30:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=VG+ph1
	Z6R6hWSdopnxQcX+6oBH6Jr4kpLVbb62hniCU=; b=qGkQkqmQNMgdUi4xmVRmht
	+gYpKtiRGz1CxdVDsVffV+97E65TXRKbDFSD7Dn9oGKwLzY5ze42vgqdqWBUhCJL
	M5eWxLkONN27MBHh2wYM4S55Um1d+pbmVshr30akeTcMcMc5dcN1xStWhtaxSuUW
	BQQtYfxppcImlhYV0UKkPM+XhchMqT649uq5EXw8BkZjguv2igclQGSxzvHzV9Vn
	AcZLB92BtouimX8HSTMS1e6jYAZmP3pxJf8E4WJxyiPD1JXd1S5AXws37Y5Bu+ry
	geGAz8Ul8f+KrohcjUu8dW26JVefq1sKC035neu1J311zT3KlRCa88BHq2al6nIg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58r562b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 08:30:45 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6YZIN2970516;
	Wed, 30 Dec 2026 08:30:45 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvpquh803-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 08:30:45 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BU8Uh9t52429100
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 08:30:43 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7100F5805C;
	Wed, 30 Dec 2026 08:30:43 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F02D5805D;
	Wed, 30 Dec 2026 08:30:37 +0000 (GMT)
Received: from [9.123.15.38] (unknown [9.123.15.38])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 08:30:36 +0000 (GMT)
Message-ID: <2c2b67e2-bfc3-4db5-8669-91f6a168e532@linux.ibm.com>
Date: Wed, 30 Dec 2026 14:00:35 +0530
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
Subject: Re: [PATCH net] s390/ctcm: Serialize fsm_timer event and argument
 updates
To: Jakub Kicinski <kuba@kernel.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        pabeni@redhat.com, wintera@linux.ibm.com, aswin@linux.ibm.com,
        hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
        borntraeger@linux.ibm.com, svens@linux.ibm.com, kees@kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
References: <20261221102720.4009317-1-nagamani@linux.ibm.com>
 <20261229172543.2c09ee27@kernel.org>
Content-Language: en-US
From: Nagamani PV <nagamani@linux.ibm.com>
In-Reply-To: <20261229172543.2c09ee27@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX0NUpzkgTMd+9
 qWmF74hYYrqzKhpfPOkv8m8mdhNyrHPzusZztedzlf3t1AXtw1NPF+kMnwdOYMZUHlJQrwC0Ld9
 ooJv1zm4BATqNkrSjQJxcTXykhiF3ejy5Youqzp+QXQcr0Z1F4FBGHI1VQUh/fMaIeKebzfnJPq
 GGxi/Fv9Lz/NVsgovUbQy+HXdK+pVA6fB2EcUfInrCB7Y7jcmcFt7mhDwQYBt1y4nJ1If8ORY/7
 uzooZxyTBgRaxnuKcvl2Fhja0eyYYQYWh7ctgAqAGfZbRox1RG972bczIq56fvgwoteIB+HlXcT
 nBuDQjPTSVhF2UwkyQzMFD0MV9G06qesXAN4oNBNDhsM2/yEOVw4OUlIPW7wEH549oD4Dq4ldgD
 R4u5yT0MZd6RHNa9CTxZ5xRPevM0NR9pnM35iwrBr0oQDrTimMHuUoRh9Hyui4fBPMcnkIynBKD
 G5zFZTaUdeMV60fkBaw==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b34c136 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=4sVkdx-JDwXVBjJAibEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: QiJ96_t8n28sfDs7hYiWhBDH_6BilUeo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMSBTYWx0ZWRfX7yp7A/NcnxFD
 iGJ56z8c7xp1kl6H4XNKzx1rylmEjGsz8RbFbGVMQXTC2xmci9s5cfwqfveod1TP5YWTCzY1He6
 78iFngqAuHcowrrEQ4M9UzAUABNCFPE=
X-Proofpoint-ORIG-GUID: 3ibgsQjbvIbTfC7n-Fj5H0h8evYlfUfQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300031



On 30/12/26 6:55 AM, Jakub Kicinski wrote:
> What does that lead to? A crash? 

I found no path to a crash or memory corruption.  Only
priv->restart_timer is armed with different events (DEV_EVENT_START,
DEV_EVENT_RESTART, DEV_EVENT_STOP), and always with the net_device as
argument, so the argument is never of the wrong type.  The effect is an
unintended event for the device FSM, for example a STOP delivered while
the device is running, which stops its channels, or a START or RESTART
delivered twice.  The other fsm_timers use a fixed event and argument.
v2 states this in the commit message.

> 
>> Cc: stable+noautosel@kernel.org # no observed failure
> 
> Did you add this tag yourself or did your LLM add it?

I added it myself.  The earlier ctcm series went in with
stable+noautosel, and I used the same tag here because no failure has
been seen outside a test module.

> I'm not sure what this means - not seen in real life or you haven't
> triggered the race even artificially?
> 

Not seen in real life.  It was found by code review and triggered
artificially: a test module with a private copy of fsm.c re-arms one
fsm_timer from several CPUs.  On the unpatched code it shows:

 - a few event/argument mismatches per minute with no injected delay
   (5 in 45 s on 8 CPUs);
 - about 1100 mismatches in 10 s with a 500 us delay injected between
   the two stores;
 - duplicate deliveries (11 to 311 in 8 s) and delivery of a cancelled
   arm with the callback entry delayed.

With v2 there were none in any of these runs.  The module does not go
through the driver's own paths.  The tag comment is reworded in v2 to
"not seen outside a test module", and the commit message says the same.

> Please address these questions / improve the commit msg
> and address sashiko feedback in a timely manner.

I replied to both Sashiko reviews earlier today.  v2 adds an ->armed flag
so a cancelled arm is never delivered, and will be sent shortly.  The
lock-free change for the fixed-pair timers will follow for net-next once
v2 is merged there.

