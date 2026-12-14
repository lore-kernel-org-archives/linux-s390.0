Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230111;
	b=fmPVDQCVD+w7Z9GIbpcJPJinr5Kaai36YGOht0TGD3ESKJUQcSRLsSsd2wQAuxKo8Bnz
	 3jIZ7Sn4kYPiVaSVqE2WF9at18T8kVcrHZ8iZjTPCyWMfwg9KgfwXs3UcGA8K325dGizr
	 iYZ6UH0j4tMumV5aRookdnkD2lc7ViWuqGlbgBVq8kndhkVFVxq9jFiucTrFVY6MdA13i
	 toyXV4tAi6nnvpdtKWgtNz0sD0NCPYiubT3GChQ8m1tEVkI3HYo0tDCAKaWeodBwl/gtT
	 a0yqTXkMCfO2ZPaihgfysQ15FdqZoP1FuvlJfkkizhDJ39oIZarYqIHMtCkzxT5jkqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n3DMYiJgtCQAyrUBEso7xdoWms429IIHjpe5VFO4Yoc=;
	b=wFpTfWCPfYmyiTF6HcAt/GtnKnzPtB1kCwf6THjtaU1Wy4eYsgn7ZmB/uznTfNmzmtuR
	 HkN1evDswwu/PvFiyzVAhHs7aji8dDYqaIVCBfqVQ/vOeIJS8b6b7rKaf/6oDuokv3kvM
	 tU4lnQmMGSbL2TtO5owsajOJ7ZYdW9Ay1O7vSZUv48FYa16Sv5CtRXwhNYpiV/DZWgNI2
	 UJUC2ZC8W6fwMT+YrILhPN/z0lBn2Jl4rTuAuAIDBYp4KlfzsYouIWivG2csYzq+ZBKKc
	 DK2nt6UUvMn+jD9vrWanv0Y7yaBDu7ubAS4lYkLppC9tWfJQjQu3qeW/+a5NW06030w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UoTRNM1E;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CCE606A68D;
	Mon, 14 Dec 2026 06:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6CCE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UoTRNM1E
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE40M8P3369484;
	Mon, 14 Dec 2026 06:34:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=n3DMYi
	JgtCQAyrUBEso7xdoWms429IIHjpe5VFO4Yoc=; b=UoTRNM1EoD1yOh8zSGCFj1
	k4RTLXxVzoyPcg0pbPeLfmCp+slQF9opoXegvPAI34VYLQAGhlRJfCmZV7Ue0g/4
	wTgnSzqMthZenozsFfij0Ce/uxnKorrcEu8lxKRxT2M+oBbGHdLKOSjxsFpJ9dxh
	zFmDfCy+3gbPSNYEx7pqqJSZqk61tajPgipCtPd/xrObJh06R4d0T4iH7DPsa/BE
	ZpRdDbwDUX94cOF+E65lfk18iaGuTwlfs/49YdVXKqKL76XYPxQYfBLlekMKBBZA
	p+YBxmmsi4ZGT4SnTm6Rqhsf/QldWFD87eu4QjOyZAMjKK6ocdFYOxQum4S/DeUA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygffftj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 06:34:52 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3nsFt1769050;
	Mon, 14 Dec 2026 06:34:51 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjktja-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 06:34:51 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE6Yoiv14615116
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 06:34:50 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 54C435805E;
	Mon, 14 Dec 2026 06:34:50 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C995658043;
	Mon, 14 Dec 2026 06:34:44 +0000 (GMT)
Received: from [9.43.55.196] (unknown [9.43.55.196])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 06:34:44 +0000 (GMT)
Message-ID: <bf23b643-2e46-4b19-9709-d6a4704ca060@linux.ibm.com>
Date: Mon, 14 Dec 2026 12:04:42 +0530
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
Subject: Re: [PATCH RFC net v5 00/10] net/iucv: serialize the HiperSockets
 receive path with the socket lock
From: Hidayath Khan <hidayath@linux.ibm.com>
To: hexlabsecurity@proton.me, Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Willem de Bruijn <willemb@google.com>,
        Alexandra Winter <wintera@linux.ibm.com>,
        Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org,
        Simon Horman <horms@kernel.org>,
        Thorsten Winkler <twinkler@linux.ibm.com>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
 <b2b5d697-8f1b-43a1-9a10-fc68f361c885@linux.ibm.com>
Content-Language: en-GB
In-Reply-To: <b2b5d697-8f1b-43a1-9a10-fc68f361c885@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: -bRC6sDbgKS9OKHxU7YDeNiTNCWjwKl4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX1xG/EQcswcPZ
 LqSE+8dtxqXyuqCC+D8le62mVT8ZH/xTVemvFtyTwg7eLBgpm3lI0XJ4e2gLMjYHF6AIsSLxMsb
 3arIDd2H5sW6IUb99heSA83RkEdATtE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX5OQ+EPMtJ0TQ
 Lhmzzgum0ypHBuQ/0Y2Vyk35Wj9yI6mCubFy6h0qBAjtZv9ikSGWMnW9t0P6oMh67SmZ4bZ7I/r
 /5REA0E635/dolVVy87addA4tc+iXYdL8LOGqJdBCaJsrWb0QfF/q781UUjr3RpnYdtwmaqcUbB
 ugmCrEhxmf5VrWZiGx/uXHGvEA50LSwDFcRDiXxSEBG6i7IRJ9o81rG3tpdffSKAGgACZQN49Qw
 pMPZVZIn10kkiNjdZs/gshIL6tRsxab09HWMNKF0FJ87dP7Tde5KBuSVKaEknvH+4e2qU4Rc6pX
 otWPdaqDYavRBDjLwafl1I5j9t5SXzFGfK7V65Prhrd5WemeDR64G/5AgZQWgCqXab09Y1VbDZq
 Ju+3W1dKo0QJA8I0G6G90qCmcC1R3bSZ+WDz0iEbbQ1vidTq2IunPH4I9sz0VLJMMCmaboexKZt
 nL9KWOClFNtxct8z6jQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1f8e0c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=P0o1KPyy8yAg6YeyuSUA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: kyVuNG1xJo-5lWWV6JA1qoHGkglHC6no
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140025


On 11/12/26 6:38 pm, Hidayath Khan wrote:
> Hi Bryam,
>
> Here is my review of v5, patch by patch.
>
> I also went through the Sashiko findings: of the six on v1, the
> missing Fixes: tags, the parked reader's -ENOTCONN, the stray frames
> charged to the control budget, and the SO_MSGLIMIT-in-IUCV_BOUND
> budget mismatch are all closed in v5 - the last one by 1/10, which
> takes one of the 2 options Sashiko proposed. The repeated-SHT one is
> covered by 2/2 of the net pair. The refused-SYN child leak is
> pre-existing and out of scope for this series; it is covered by a
> fix we are holding until stage 1 lands. The v4 AI review items are
> in your v5 changelogs as fixed. Nothing unaddressed remains that I
> can find.
>
> Per patch review:
>
> 1/10 - no comments from me. Alexandra has reviewed it, and my runs
>     cover it: on the z/VM guest the option was refused with the SYN
>     still unanswered in 128 of 130 cycles.
> 2/10 - no comments.
> 3/10 - no comments. Verified on hardware, z/VM guest: prompt -EPIPE
>     in 595 of 595 cycles.
> 4/10 - one note. This also changes the classic z/VM transport -
>     recvmsg() and the sendmsg() memory wait are shared code. My runs
>     were HiperSockets only. I will run a classic IUCV test between
>     two guests before this drops the RFC tag.
> 5/10 - looks fine.
> 6/10 - no race left that I can see. (For later, not for this
>     series: deferring all frames while the socket is owned would
>     make 7/10 unnecessary.)
> 7/10 - no comments. Verified on hardware, LPARs: 59779 cycles,
>     0 misses.
> 8/10 - in iucv_sock_recv_skb(), when the state is IUCV_DISCONN but
>     sk_receive_queue is not empty, please read what is queued before
>     returning -ENOTCONN. Your mdelay test shows a call that returns
>     -ENOTCONN while a byte is queued, and the next calls then return
>     the byte and EOF - the reader should get the byte first.
> 9/10 - no comments.
> 10/10 - no comments. 

Hi Bryam,

Two comments I missed in my review.

4/10: I agree with Sashiko's MSG_PEEK report on this patch: the wait
should end on a new skb, as in __skb_wait_for_more_packets(), not on
a non-empty queue.

9/10: Please use the same pattern as TX_NOTIFY_DELAYED_OK:

     if (atomic_dec_return(&iucv->pendings) <= 0)
         iucv_sock_wake_msglim(sk);

so a sender waiting on pendings is woken (Sashiko's report on this
patch).

On the Sashiko findings on the linux-s390 list, which I had missed:
the v1 to v4 findings about stage 1 are fixed in v5. On v5, apart
from the two above and the 8/10 one I already asked for in the
review, the rest are annotations or performance points, or need a
forged frame, so I would leave them out of stage 1.

Thanks,
Hidayath

>
> Thanks,
> Hidayath
