Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615456;
	b=wMOT46vi66Tgwa4P4RleP1JayAylajxh3q1+r0A21ifGicHb7F8TciTH0yYu27J3GxZe
	 Ut58ETLZcKGi1re6FtTDG4pBfuL5KS5cv/qMGxyM7n82nE6s/Vm+1ZJ9UMgfGL4cTV29J
	 IrNlDjUEzKOAYvR0C1LddNQHeRwfCue3VfR0InUpm8UanbZFbQZO51PLjdQOa7IiqKr7a
	 I3TxO7SqNzlIvSIsl08Vveady/a8dv+8b/w7twmJzbz+StsEHcReMkVqe2TAWN4LWFEUc
	 w4H7Az2lAj9VDDcu0f/e2nNCIGmcUsK++Juj+fYGowkceRJ0j/gj7D36q0RZEYDTcEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bUGrqtH9hLrmcnTpkFKQ4k9I7vr3xxKs0IJ5trrKUHg=;
	b=072loxK12zl3xeoKayV4FQoNmlkk3JsYqZPAdujjK6bcJzYWxdfFxgI1nbD+sna2RvIb
	 nI+AvKe0cy3z3PbnQJORaf7CDYk50BQ9vS2yYePNv2vUG5ALoIe7iC9SDNzjA1fGdv1ZL
	 AF3J2YSsQLq+1WPjjAtt5bZX09x3zpsUJlH9v5xYU0UN8rTBM4htuSli4QrGqpEkYKa7Y
	 n3BPc+6PeIyS03FY2OArQuWXcpizMxWNyBtmOp7TA+YUZkmtNpDRgCpSuMxCGl/OF2oX+
	 OBLBjvjqDaUJm0bThTCWu2Ir7jLdYoT0mq50gXQAtVnKyITM+CboX/m/D1axVQB0khA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rzIsGK4b;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7A8606A31F;
	Wed, 30 Dec 2026 07:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B7A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rzIsGK4b
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU70Lkd1785144;
	Wed, 30 Dec 2026 07:24:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=bUGrqt
	H9hLrmcnTpkFKQ4k9I7vr3xxKs0IJ5trrKUHg=; b=rzIsGK4bcqLTB8lzM9T4/e
	s/0qOzyWTCF0GD5ZkNqt754RfkcdfHkqjT0FMgRuSUYlVY9KHpwh0Kfpqky5PNmU
	BYD3CV6hJVwR5xkCE+1tvFhFrykDqHnY4Nhmwo3AstReR1BWws+k5DiWEgYLCisX
	MmfGv+7AYOxTV3jhwV5YsW6RIopKSQvuTjAN/kTYxtJaHwMMKdTbbHXZigT09F/z
	o3IGv5lPMT8VX04NI55LblpsUXyegDzBzXmAjYCSbdTymnENSbCJwwcIwUMKy3xY
	9AAfH72XFF+WUoQC9xwvQlpV/ldMfEKvNaLhyx97ZpqzIY2DN5w02h+o52C0X/5A
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57uvv4c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 07:24:02 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6YMr03361492;
	Wed, 30 Dec 2026 07:24:01 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtr9wau4x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 07:24:01 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BU7O04X43188568
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 07:24:00 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3B4BB5805C;
	Wed, 30 Dec 2026 07:24:00 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A5C1C5805D;
	Wed, 30 Dec 2026 07:23:53 +0000 (GMT)
Received: from [9.123.15.38] (unknown [9.123.15.38])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 07:23:53 +0000 (GMT)
Message-ID: <01531258-48c6-40af-9f8a-389d3a62299c@linux.ibm.com>
Date: Wed, 30 Dec 2026 12:53:52 +0530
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
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, wintera@linux.ibm.com,
        aswin@linux.ibm.com, hca@linux.ibm.com, gor@linux.ibm.com,
        agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com,
        kees@kernel.org, linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        sashiko-bot@kernel.org, stable+noautosel@kernel.org
References: <20261221102720.4009317-1-nagamani@linux.ibm.com>
 <179810811655.179043.13036295577019527252@kernel.org>
Content-Language: en-US
From: Nagamani PV <nagamani@linux.ibm.com>
In-Reply-To: <179810811655.179043.13036295577019527252@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: jT4QFrwkPPHcdLkZMt8mq2jM5mXtI8JE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfXx/YSkVnXvVHj
 zUAyy90PGkWSahjvVo8gZMloE3hFLNIGmG6Rt9ybtTTGjX97bajcpvDYy0DBtRWfSp5gJj8eF+d
 KNxEwuWkY0gUJfUgHVtGGu7DyS7qGjE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfXz54E4X36uBq/
 MkSR/T9XDYM42BDKqZiarc+YpWNW9RYRRxh9kmik+cfCQKI/xJNkGD6MkN4W2v8SwcamuHtw7qz
 fuFYQjRbRcinNh5e/xvMpFijuG3juw1XCTlibqHhYxsjmbOQxvprgD523lSIuHjGMrqZG2E9pHI
 tgCrpB/Vrx+49pfimSEepuePl+lPcYw0LFUotPkDLNMAM1Ej22NtgLiMAntANgDC3ohpzmol4JO
 Kq1R9QaCUwvQP5blg7bQOZ4ZbMJjuEfX4w78vITWVmZ0F/V+XnFSoqx6VmI3aIaCiDtlbYGGWk0
 K8bKPAuQ9pjDfd2kVveB1BsgGIZHtcf8mn4JzF8z3TjyqBO5+BPdO7tuE4nyEmj0OoDfi50/dn/
 uH2DLVMFiBgwJuj4wEACQot1kiL79WAqmlt2TymCDSQGSjemUBo3Op9/axuiuziLGjSqtpxLoDG
 zHfRB6rWxXZYM8mHwQQ==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b34b192 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=PhtNP6v-xTXBXqBaD4AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: a0OCYmPKdI579E3Cclya9EwEyy83HyTW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300027

Thanks for the review.  v2 fixes the first finding; the second is
pre-existing and fixed separately.


On 24/12/26 3:58 PM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> 
> Can this check still let fsm_expire_timer() deliver the pair of an arm
> that was cancelled and never expired?
> 

Yes.  v2 adds an ->armed flag, set by fsm_addtimer()/fsm_modtimer() and
cleared by fsm_deltimer(), all under the per-timer lock.  The callback
delivers only if the timer is armed and not pending.  As you note, locking
fsm_deltimer() alone would not be enough; in the reported interleaving the
callback now sees !armed and returns.

A re-arm that races with an expiry supersedes it; if that re-arm is then
cancelled, the superseded expiry is not replayed.  This is intended for
priv->restart_timer, the only timer whose event changes.

> 
> [Severity: High]
> 
> This is a pre-existing issue and was not introduced by this patch. Now
> that the callback also writes to this->lock, what keeps the fsm_timer
> alive here for priv->restart_timer and grp->timer?
> 
Nothing does; this is a real bug that this patch does not introduce.
grp->timer and priv->restart_timer are not shut down before
ctcm_free_netdevice() frees the fsm objects.  The fix is the one you
suggest, timer_shutdown_sync() on both before the frees.  A patch doing
that, "s390/ctcm: Shut down timers on dev offline" by Aswin Karuvally, is
being prepared and will be sent separately; it is independent of this
patch.

pw-bot: cr

