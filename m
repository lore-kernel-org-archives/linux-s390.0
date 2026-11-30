Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053524;
	b=ob68qDJB2W/f7xJeS2Zq48pd7JbLAYMNS3xgMIKT02hBdxwDgWbe5YVQJukpm+B28nQF
	 d2o7LBVr2ERuqmuXusQoC58mbuXYHPKjoGvB64D/p7mc7DHxkh14R8hyt4yn2iWsW45Lk
	 SjQ1pHPjojEndDmiunyPph0lkhuVCW/P/oa5oJ51H+rrYKaoh1AwhALRJBWKCI/BsgvXk
	 7dK/+Xb6ZEoBhmFmYHBd+zS+gXOnsJDY3Aiw5bFUAaRTy76GnwsBVeTG5GcsAC3cJdpKM
	 NXD2apjQA3osWCy3K7m2NJcgtjiYuwT3q+el0CxSCtqjukPW7SpPVLfHmWVhietoGDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=drDdiSNXSjsXPeyR5MqHfO3OvYIdpxYNQ6WK86e3dd0=;
	b=xHObjvmnoPpUwSOFK2MjlvbiyHg0HdNOJU/ZfJzR/ofu1gCrdo5z8HbSLV+IKsuDjZ/O
	 AQ35vIFmoZT2aixoqpSA9XV5h2V4fZXAgrE5kwU5eWVrsWr1HAyHDIwaY37TApw84+WOo
	 sw8dJmuXzDQeQjDHA/3ucHmN+7XKknopLWSht4Ms7/Sb7mXWyzf2LPctinfPtS3CObbUi
	 04BMWGHSLfgVxnxl+IUD01tnMF+DOAJ5HEYnphra09Q5wbDXUn5eNld4y1+BgqcMovVjT
	 BfGd1ch5rqUh7yBTQBWieb7+yIzo7rlKLAh86qP1B0Yan2fFTyOEpwQc1eJXxGYo2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YrjUilg7;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB183606A325;
	Mon, 30 Nov 2026 15:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB183606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YrjUilg7
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDYVeg1645025;
	Mon, 30 Nov 2026 15:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=drDdiS
	NXSjsXPeyR5MqHfO3OvYIdpxYNQ6WK86e3dd0=; b=YrjUilg7BGpinsfHvNydvm
	ghMFweChVHmJ+WHCUc5EswxKhDoGK6keRFNi60P+MfrS1c2ku8CgsSmO9LqiFvA0
	dvdYR9XxakXC0dG1VmxmcfNe/LZRfWfimP1vMHqA+caa4WFXC3Zcm4OWyW2coAIf
	P72WvyXasdD6Le9AmMaAO41nD38UcZ3FU8OWZVFnffBiNcgi9jraw52D91OgQ5xh
	Opcl7z2bbCy+sHFVm9yDG0VoT733JKoEyXHnPAI6C+vTwn17CUUEVDYjosSNtK/T
	6r9XU5kR8Iw3IHL9owIflaLftc2EiXY/WPtSMyUv/IdjGKTTZftYirHlJ/43eXRw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt0hj2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 15:45:07 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDJFR91148430;
	Mon, 30 Nov 2026 15:45:06 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgncg8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 15:45:06 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUFj4Fh24904234
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 15:45:04 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CADA75805A;
	Mon, 30 Nov 2026 15:45:04 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7E01158054;
	Mon, 30 Nov 2026 15:44:59 +0000 (GMT)
Received: from [9.124.210.21] (unknown [9.124.210.21])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 15:44:59 +0000 (GMT)
Message-ID: <da6ea2bb-7226-4b4c-81a4-88ffc3a98f91@linux.ibm.com>
Date: Mon, 30 Nov 2026 21:14:57 +0530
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
Subject: Re: [PATCH RFC net v4 0/8] net/iucv: serialize the HiperSockets
 receive path with the socket lock
From: Hidayath Khan <hidayath@linux.ibm.com>
To: hexlabsecurity@proton.me, Jakub Kicinski <kuba@kernel.org>,
        Alexandra Winter <wintera@linux.ibm.com>,
        Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Thorsten Winkler <twinkler@linux.ibm.com>,
        Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>,
        linux-s390@vger.kernel.org
References: <20261114-b4-disp-fc0634a3-v4-0-f96c506447ce@proton.me>
 <38c4aaed-3cf6-43d7-a6b8-845f809a4ec6@linux.ibm.com>
Content-Language: en-GB
In-Reply-To: <38c4aaed-3cf6-43d7-a6b8-845f809a4ec6@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: FwhNuBqLUM0NJ5fQpiM6Y6fApB28VPX3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX/PFZtV8z7MdX
 jRQtYDQDUrD2IJdDjZaqYQOFUAv4JgRzDEDNABvmrMZrSIPGVv1cpUoG4ngcre65lh37zADjEab
 4vjDv35k7Rb/THBcNd2r+DFLAoWSDWHwYssmo1etI81xqidZBxutyeNw+y+XmAIvdjCDf3m8Of7
 BXZc/bFKppsbsjbJjEmXYrfWhK/L9ehUnPs0mFB+qLQ7B3hKwBqc1DT+fy+7fgv+BjDYJgNkKiv
 Ovt+j+RCY4AGIhZLeY1Up/fHCHNddEF8zpDC5r7LB5TUAnn0lq5rA8nnunFfCn/sBcPqBDNHqKP
 mUlmqEAnDxeNt0WPxngWOD/wdqwOReN6BhyW9W0YgV9OF9ZAZmLf9l5Zln+z+eQjUIFduRiLzz/
 RRyzubKgZGQRo1HQPLeRc9E5b4zkmw410Xoh2BUDrTZ6kSr3kfieig7cg85jwj8PdQScMqgSwvC
 p/hekDco4NKgU5hJOgQ==
X-Proofpoint-GUID: FwhNuBqLUM0NJ5fQpiM6Y6fApB28VPX3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX71xr+g8o0gCl
 +ddFErAS/Ldcoe9ql0eLNadkZ1asMURr3u4CHcyoK98fsA7/HJHHRpeNYcg8GDItZHyUEqpXuHO
 KEe5X+6SM0GCZwvqI4STuTGfzMxYDW0=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0d9a03 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=AdUxwWreVLD3XBN1YcEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300062


On 30/11/26 2:04 pm, Hidayath Khan wrote:
> Hi Bryam,
>
> Here are the Stage 1 v4 patch series results from the z/VM machine.
>
> One z/VM guest with two HiperSockets, 7.4.0-rc4+, 4 CPUs, 
> afiucv_test_locking_hs.
> Baselines in brackets are my v1 run on net-next.
>
>   sk_shutdown      0 misses / 97678 cycles     (565 / 7281)
>   shut_rd          0 misses / 148 cycles       (32 / 212)
>   recvrecv         0 backwards / 4.2M words    (3917 backwards)
>   rxclose          0 of 127 races              (51 / 906)
>   fin_wake         32086 EOF, 0 ENOTCONN       (ENOTCONN 13627 / 13627)
>   msglimit_bound   0 lost / 16470 cycles       (1 lost / 6297)
>   backlog          0 lost over 312602 windows  (guard)
>
> msglimit_bound also ran three times for 300 s: 41234, 41393 and 41226 
> cycles,
> no data lost in any of them.
>
> KASAN + PROVE_LOCKING + DEBUG_ATOMIC_SLEEP: no report from any 
> scenario. That
> is the control I expected rather than a result, since stage 1's 
> defects are
> missing locks and show up as lost data or a wrong errno, not as bad 
> memory.
>
> KCSAN: no af_iucv report left that this series owns. In a v3 run I did 
> not
> post I had 19 reports between afiucv_hs_dispatch and iucv_send_ctrl, 
> and they
> are gone, so 2/8 does what it says on the z/VM machine too.
>
> Note: KCSAN has one af_iucv pair left, 22 reports: __iucv_sock_close 
> against
> afiucv_hs_rcv on hs_dev, read from the NAPI receive path and written from
> close(). 1/2 of the two net fixes covers it, as your cover letter says.
>
> I went through the series as well. Two questions on 6/8, neither of which
> should change behaviour.
>
> In afiucv_hs_backlog_rcv(), on a data, SHT or WIN frame dev stays NULL 
> and
> tracker is never set, and the netdev_put() at the end still runs. 
> Harmless,
> since netdev_put() tests dev first, but should it be under if (dev) 
> rather
> than passing the address of an uninitialised local? The rest of that 
> function
> looks right to me, including copying dev and the tracker out before the
> dispatch consumes the skb.
>
> afiucv_hs_backlog_add() reads sk->sk_max_ack_backlog plainly in 
> softirq, while
> iucv_sock_listen() writes it plainly under lock_sock(). 
> sk_acceptq_is_full()
> uses READ_ONCE(), and v2 had a WRITE_ONCE() in listen() that v3 dropped.
> Should both be marked again? KCSAN did not report it here and a stale 
> read
> costs one frame of budget, so this looks like annotation rather than a 
> bug.
>
> On your question about 2/8, and on the stable tags and which tree the 
> later
> patches belong in: Alexandra and I will come back to you on those 
> together.
2/8 stays a patch of its own.

The series should go to stable as a unit. Could you say in each 
changelog why
the patch is needed in stable ? Is 5/8 included as a prerequisite ?
>
> Thanks,
> Hidayath
