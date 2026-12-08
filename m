Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734755;
	b=MiCBr6CHwNFZS+ZunxvlqlDDJqIC1zOs6LGPJl66J/au3KPtgzOwXc4f9SIhbr015W1u
	 ELhVYvLDUAFeFv6DJv09DqewyhOtyENGcfFCRJFBeXOFaLwDmso2kEjQu7Yxo4syMMI3Y
	 H/INWsT8Z5hcqVqrMtpPZPljet7WuKINFN1VoLOHkF5Td5TCXEbzb125inSAO5Vee3CeX
	 cLFtl5xHXu2CUWHYUvuXXvH01C0tI7yfXSWBnTBet2B17QQrGo/EQvLB9OIBB1RqTJfHv
	 9ur5/Ll7wn2rDL7qvsEupAmLdQBL9eL+CqaH+3K0n3vL2/VW1AqtCpNHh+AiSl91Hvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zEFZJJc8z+5bxOvg0l+ZBeT94VfCjLZ2/nA4XtGFAq4=;
	b=K/ITw4CHataK6GCQtKGYquH6PAoYKw+gCx6Jq7pzbXL/24BiSBSba3PLiDIrxsaSPWa1
	 e2b2wmm7qW4UtYUNC7FuUeJydqvzrIDBwqxrykVbCXixHNg1AxrflzYrKVKAUvJt22iT8
	 zpxgntF4TdQIJd4IXZJgsal3Nu0/OE3VmrQdBYlyk07MEjeszzo5fRmZAeB67XgCHe3wr
	 MshInHDM1C4tYF+sqjn0q54Xtk2Mhoa/fBATECLec0v6KKxQuTIRiuWVXO7jxnsPXDauM
	 EWUM9Fi2ZivNhGj/yHKPhXOcjl15CLk/n04kQXQNpcGVCKvh8ml7lBBLQxVfH7zseNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pOwq3i99;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C26606A31D;
	Tue,  8 Dec 2026 12:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pOwq3i99
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CV9323396950;
	Tue, 8 Dec 2026 12:58:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=zEFZJJ
	c8z+5bxOvg0l+ZBeT94VfCjLZ2/nA4XtGFAq4=; b=pOwq3i99WrTh1G83/H1NA5
	msrTud//3rPgxPJDfrmebhrIPCfpythTpcBtL69ku5ZtQyU+971cpeHOr/H8vEve
	PepskVSWKzLwjrCvLdqacSudrfjhs/bRElbukAhogo15Pa70qRY/ogb6zJO9FeqJ
	X1SQDX4UDVfsOO8J4X7qvW+aax4giL3tY8lmUQFC+5T6r2QJj+H9DnyqudDiOHpm
	lBKWNYy89kdYUC9yePhFHS+aYLKV6MBzC1Ahcg4nQcRbMB8eOV+U88WHuaEV0eg+
	DHte9MJcZGSyTyV7M9jpHbVhXgUpakfGllcOWirq+sTEBvB44i4c9t0Hx03g9TKA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qp54d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:58:55 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYM211043719;
	Tue, 8 Dec 2026 12:58:54 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehaamn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:58:54 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8CwrTA31130114
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 12:58:53 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1520258059;
	Tue,  8 Dec 2026 12:58:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B36A058058;
	Tue,  8 Dec 2026 12:58:48 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 12:58:48 +0000 (GMT)
Message-ID: <8b49b2b4-c6b4-4312-bd69-a6701fcd22a6@linux.ibm.com>
Date: Tue, 8 Dec 2026 13:58:47 +0100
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
Subject: Re: [PATCH 00/10] s390: Host interrupt handling for SAE guests
To: Andreas Grapentin <gra@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark
 <james.clark@linaro.org>,
        Hendrik Brueckner <brueckner@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: ASk517U6y7yuWU8-YuNQ-UHgE0lyMmLs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX0JmaqtuovkoR
 O8qJrtKPQxPQxzeBTvpY/2LeeC39cK8KtrUOX820H3RODh+BXQwnaNiYDKme4HUe7qimvpVJ6ih
 XFl20lUw+7a4zl+magm9jwD6x9oPGEQOjH0XZvY1c4r3oBiwvyulbkrHF7aK8ibgZpiRYJUYFXc
 lamRwDJwLve5V7xqFVKMtDZ1TEDxSlu+hkkmsDg3FemzhGTXZZID2iUXjSnFqgTZPxzPhLe388x
 lp97BVP+csxRjJZJINIP220A00q79wMHsZ7dT7n2XoQXaSRAPYhg4YhqRVPYyE+lMnIa4CMDCtR
 yn47KzlYIIOtIN8Dk+N96md6SKFPBHPQ7BExJmaRjW6fJFTPv+WQZ7Cl4bkk8fDm4pVSAMDk0jM
 KGGL+kCUFgCkvk7NrADbaiFMAJt6IQ69+iXoR2KdgoSIcHx9SL5fVoxg45xbSozKyrwI/wqyQKX
 en3nXgMt8CIgPSOqrzw==
X-Proofpoint-ORIG-GUID: 1IRGY5Bqzf9wGiKCQEih-aekCINkceF2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfXxy7TwWlI3Rjm
 cyH9S4euiAMpggo2cTcbON8oGE701HCtLen5Ybxfn9ZMg/Yorrr813bZEfE0LOezXTlHv6aBrzz
 26e2m/3SROEF6peUCI7Vz6vj7TpdRLE=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17ff10 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=4is3wM9H0eKriXPyEVwA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080042

Am 04.12.26 um 13:09 schrieb Andreas Grapentin:
[..]
> Andreas Grapentin (1):
>        s390/perf: Recognize SAE guests
> 
> Steffen Eiden (7):
>        s390/sae: Prepare handling host interrupts during SAE execution
>        s390/sae: Add sae_entry and sae_exit symbols
>        KVM: s390: Share mcck_volatile_info between KVMs
>        s390: Rename CIF_MCCK_GUEST to CIF_MCCK_SIE
>        s390/nmi: Handle MCCKs for SAE guests
>        KVM: s390: arm64: Enable SError injection
>        KVM: s390: arm64: Enable mcck forwarding
> 
> Sven Schnelle (2):
>        s390/irq: Add kvm_exit callback for arm-on-s390
>        KVM: s390: arm64: Enable host irq
> 
>   arch/s390/include/asm/irq.h                 |   2 +
>   arch/s390/include/asm/kvm_host.h            |   3 +
>   arch/s390/include/asm/kvm_host_arm64.h      |   3 +
>   arch/s390/include/asm/kvm_host_s390.h       |   2 -
>   arch/s390/include/asm/kvm_host_s390_types.h |  14 ----
>   arch/s390/include/asm/kvm_host_types.h      |  14 ++++
>   arch/s390/include/asm/nmi.h                 |   6 +-
>   arch/s390/include/asm/processor.h           |   6 +-
>   arch/s390/include/asm/ptrace.h              |   3 +
>   arch/s390/include/asm/sae.h                 |   2 +-
>   arch/s390/include/asm/stacktrace.h          |   3 +
>   arch/s390/include/asm/thread_info.h         |   8 ++-
>   arch/s390/kernel/asm-offsets.c              |   6 +-
>   arch/s390/kernel/entry.S                    |  68 ++++++++++++++++---
>   arch/s390/kernel/irq.c                      |   9 +++
>   arch/s390/kernel/nmi.c                      |  58 +++++++++++++---
>   arch/s390/kernel/perf_event.c               |  62 +++++++++++++----
>   arch/s390/kvm/arm64/arm.c                   | 100 +++++++++++++++++++++++-----
>   arch/s390/kvm/arm64/inject_fault.c          |  15 +++++
>   arch/s390/kvm/arm64/reset.c                 |   3 +
>   20 files changed, 317 insertions(+), 70 deletions(-)
So i will queue this for kvms390/next. The only question that I want to answer myself
is if I add the perf fixup in this series or not.


