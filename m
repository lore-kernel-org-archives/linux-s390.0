Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388578;
	b=gkNzMcGH5biF71z8Y6SxEBR413QuvjsumFh9axadUZ/6lAVugOOyrxOOLrF96NATUlpZ
	 qXiCbQAwKRLFsKILSmHhmNUhKn7HzkR83iOXjvc8K9TLjTE/qkd01eMSSEhPVbS+C2H5d
	 O48RAwPuosXAYqU5fhVpb+HHj0Ux9XXJzkXv9GEV7ReLa5GWkhO2u9taGyEpeMw8WANQP
	 W52TdkNVEeW+VrJrHRNzbpl5/vkzSw2sOqBHJ5wrbn9vH0pz9BEMgMNQi3Bbm8qXvwOKo
	 QAXUrpiCfpZofg9p+pVRtqY1AwNBYf6yUDU62FYzDrelLY5aBpCedaCAMM9CeYlLqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gMnfROf2cy9uLGynhzDzBI7M1RZh6z2SnJzsG1vYyNc=;
	b=VaYHvYXS1c8UfU4YVsUbwVNAjDCAmSxYiLdPmBOqqTNp/O0/iqoN3o7XMXI8BevGeudK
	 ZU6rREbyb0t8uq4z7yhEYFA0Ybcy8yHHVzKyRuNJOh3OhTDFjCfS22PFaMdvI/i9CgLkk
	 GMuH/bd8cKvI9I0tGHOibwhh3KQbSvo1sCi6vCODxDdTI5kWma7Vix8orrNJ7NYtlaTUA
	 xq5njQDrSUiu7jiOZlFtJOVRkFCu5Dou4v6xxFy9/TNXZ6Tq8SfY0plMIdHTcTnmNKwOH
	 jfz9HqoS3evZiE9qqsY0VDjMAL07B2BzrYafrgYZC3hXGNX6XN4tEdf3dhXTBSCY8MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ETVkNVCU;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717A0606A322;
	Fri,  4 Dec 2026 12:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 717A0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ETVkNVCU
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYk6M1973906;
	Fri, 4 Dec 2026 12:49:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=gMnfRO
	f2cy9uLGynhzDzBI7M1RZh6z2SnJzsG1vYyNc=; b=ETVkNVCUkPfqOo7iN7GUJi
	xUMimllQF9XFDPZj31KWeeq2BG1urebq5PnNiut6XcwdTvgsdb7S9QQynmYQmX8g
	ynMYqa+0M6Phw3gnRX2zYiA5hBb7Hy/LuM4BPfh/tRI37OmECv2Y+uaakpLS9pb3
	Nw1sbcq5YEy6ZyQ0n7M8Bdo4glpsEtCq9HV10e/hQH1gBKe5oftqV9PEWdQV+qQA
	tRaPIocnNY8RhgdqNBE5VlyclBXKvWvxXX7Ae1pRGzwB5QA6Jcn2tfMGfQRw0uqB
	MSX/kLmdmHTy6J2Wb4WE21uiWwRw+aRDKPOCH+qvoD+r9oKpxEmywB99XR1HrdTA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghhje5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:49:35 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJO1j1297674;
	Fri, 4 Dec 2026 12:49:35 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsjtxv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:49:34 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CnUZh36045058
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:49:31 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CDB5B20043;
	Fri,  4 Dec 2026 12:49:30 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9D77A20040;
	Fri,  4 Dec 2026 12:49:30 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with SMTP;
	Fri,  4 Dec 2026 12:49:30 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:49:27 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Janosch Frank <frankja@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens
 <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David
 Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 0/2] KVM: s390: fix longstanding s390 debug feature bug
Message-ID: <20261204134927.06e4013f@p-imbrenda>
In-Reply-To: <20261204091131.150681-1-borntraeger@linux.ibm.com>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
Organization: IBM
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: krqPbw3XyWZ7j2DKxBrE69TuR5vq527d
X-Proofpoint-GUID: krqPbw3XyWZ7j2DKxBrE69TuR5vq527d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MCBTYWx0ZWRfXyWMo1pd7XOkO
 XetaOegDHb4Xz2Jfq3EslSgCfrjL6cmLRdH5W5z8Wsz0wznz12tRs+nkdGrygJFtvQsMwlOEXsK
 Cwckl9spyG5LywbafxxiRVM1WKxQoVCvDgrWBZtckFO+XQze/QP0xTuYmFTX9AfdpH+j90L9Uu1
 9+xqowqW4312i/vMA980MiETPT86ZKJPI7CzwEYU3XqctpuNuKNia2GajpxpG1YXzbr43NAZGHO
 OIjy+97UM2Ir0bxoY//t0iweRM1OJQPoaD5VVxkn39v6DwnQ0vE2gx5Y9cna56JumGpNpIXmzn6
 wWjY5sbiHs3hccEhvo+1xtMJxv57+JApzIJmEV+HALpsNGgZANIJKCwNvKQC0jfWpJrP0UwAZBF
 PQ/bIEFZgAZKor1u7OA5uIeVhGD3k9amSEwqmeznTy35EjiIgKGCP531U5r8FpfZS3vsBzQKtEq
 W5mhBHWX2CPloy+vt7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MCBTYWx0ZWRfX4tjByYCtjPx6
 ymUsrCO47re4qYxdOPNDXE+wYXmMQSwpBcYc48PMAJnqDKEr7scu+WG07j6HsfZNXLyFD0CZsaM
 LqdcSH98tmYKXgI4qiGV6ln2bZ6TeV0=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b12b6df cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=MlPGCG4oUpKzS8rON5UA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040050

On Fri,  4 Dec 2026 10:11:29 +0100
Christian Borntraeger <borntraeger@linux.ibm.com> wrote:

> There is a longstanding bug in s390 kvm that was already fixed by
> the arm on s390 variant.
> 
> If a process creates 2 VMs the s390 debug feature does not work:
> 	debugfs: 'kvm-<pid>' already exists in 's390dbf'
> Fix this for s390 and change the arm64 variant to match the numbering.
> 
> Christian Borntraeger (2):
>   KVM: s390: Use a unique s390dbf name per VM
>   KVM: s390: arm64: Use a sequence number in the s390dbf name
> 
>  arch/s390/kvm/arm64/arm.c | 3 ++-
>  arch/s390/kvm/s390/s390.c | 6 ++++--
>  2 files changed, 6 insertions(+), 3 deletions(-)
> 

I don't like that the counters are global, and not per-pid. Apart from
the fact that it doesn't look nice, it also means that it can overflow
"easily" (think of a system that spawns lots of very short lived
micro-vms all the time).

can you make it an atomic64_t? (and then also increase the size of the
buffer). That way still won't look nice, but at least we can
exclude overflows.

otherwise make the counter per-pid, but that sounds unnecessarily
complicated.
