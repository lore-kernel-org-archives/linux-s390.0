Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641945;
	b=IhxLBykOEhXw20aQ+ce1zjuutjE3Qnk1S5PFqWBbkhOG3WOgah6+yh2IVdNbWF3ijwtb
	 wMb6XZFTmc9OR1WeOwSgYDYqkT1wH5UQHfLj7iFHtgG7+QU0Mh07WzCZeo4od9ks1x/CS
	 P20opf5uRp1lJolo5xroZ2h1gXyAWrGhZxTkilKyniRP7xeZLuRDf0PSaQJiA5nHGlrC3
	 oceFfATF4BZHIo3FIzWi/jwqjog+bUgphHf2LOjlARx/9J3JnsjQfoX9fjEvpnjn6Puni
	 T+5nKROLRCRfP3M8UQlbWrRUDfAWmLF/wvht/ircqCTYVxCAZ2aWMypCu9kpfmovTWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ihQkl94BXfbI0y8b/5g5i9Bl860/oFSNvDt5z9x+FDs=;
	b=ciN4XLigwnGe2X8uJRbaS0qvMZ3Y2OS0EFcOqcAnShWgn7TbQTbqOPRMEpJ9fdNuav3n
	 GUuoM8j9o+FNGwUfAvKKgQfsXp2HuDY0+Zo3tEu4KVrQsniomA4jui/TFWRyrCnFCEyVV
	 KEemlOMi+H6Fe5gYGaD6FaPWfhQzgp3jJ/q3Lj/G7c00QEuNMT+nuMN5zgS+N0cmKbLLU
	 SzLObv3ru0R2mIpYZSEgDJ58AYItsvQLOeTHoTLymA7Q9lf5MbYJJtnie0NvbrIfszoEC
	 G5JvcZqPuwGdsjVwv2j5fGcOoS1CzTvxezQE3ch2J+ejWytwv3zjKnSj0PuBLog68Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=o3Hvat04;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEA8606A31D;
	Mon,  7 Dec 2026 11:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=o3Hvat04
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUZ8D266518;
	Mon, 7 Dec 2026 11:12:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ihQkl94BXfbI0y8b/5g5i9Bl860/oF
	SNvDt5z9x+FDs=; b=o3Hvat04a5hEFINuBUhV1KglC91JbKMrnd42XJZD4mFZjT
	h+Ss2+vHuFur2441dV1pBriM9EH7LVJE7PclfB6NVaP4YvXWevX9S6ih0QTF/5yF
	6e3N7rAyBt+hiuVMuD2DnH7+sqn69FRNsU+NVQiCF0Xxohnbi3FGrwbs48qcU4nV
	8M/MbkiFbAVPm4+2r9Asem42ZU6g4ii6Mt3vY6sr64ccvV8qYUbaOy2rGq71gTHd
	3K2A8ztYw9caxiLezogwCM3RGQ+joQ+Vyb363ucdXd0K3k2qEUbTChUoQYMMyCw7
	8o0QVDal8PTrgyHPZJHtEgqpVpvdhArzTGsE0aaw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qgcxx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:12:11 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYLvv3798857;
	Mon, 7 Dec 2026 11:12:10 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk4tey-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:12:10 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7BC8I73539916
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:12:08 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 873C05805D;
	Mon,  7 Dec 2026 11:12:08 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF01A58063;
	Mon,  7 Dec 2026 11:12:04 +0000 (GMT)
Received: from osiris (unknown [9.87.150.138])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 11:12:04 +0000 (GMT)
Date: Mon, 7 Dec 2026 12:10:55 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Andreas Grapentin <gra@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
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
        James Clark <james.clark@linaro.org>, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 07/10] s390/nmi: Handle MCCKs for SAE guests
Message-ID: <20261207111055.27838C88-hca@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-7-a8387ee8a380@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-host-irq-v1-7-a8387ee8a380@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: ycbp84NaLXocdorCJv9Ryb0ScJ0HBVGl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX4l7vPA/WGfap
 U6iKIext5MjchzvDrWKIHdByMQ8aOrgMs84nOgyfDjaB2LLS9U+k9u68i8R/BnGyhYgshfCitL3
 WYZK5r6ME9fj5YgEp0FsPZd1+T1JTcstyHd71TRc8Ly/+zEMQrRUKmJ6aIxoU9w0FVuesh5jS7L
 4yHCGOYP9d+EfOhu05+wdtXOGSKnkoGZmwVlICRbF253K7p+WnLPfd68HO1laeWmIq4VxHcKq2r
 IAvkzMCxoG7KEYH6PCEt2kIADTrLBwezHx0byQdVBul0VWjvthKY5whAVwK/wyil+WGy9Dn6/rw
 p/l7eleYBJufL0YASyAB0pmQDsip6brBwiQxPw5Wa99q3qXET4dSKhZV3ynimGVa7iQ2xUKldMc
 sGQEQ/qxsy7bvvj+5rIQ4vCFwHvH9VSzFZwczV1fUZXaNU8YHyrkpKlWxrrUM4a9338KnhRlxRG
 BJ0/eToVPTGmdLEqOLA==
X-Proofpoint-ORIG-GUID: wmg1dK59bygG_aspNQuok7rqSA2X_L4K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXyr1qbyhjNiXp
 NnnurtuwNoFDQzbv39P5qH8PtopyUGlgWuDS2qm0cnEkp11QHxeP6q9Co6Rh+jLtGGgMdEF7aTH
 K7a3a0TQjKIXKk9Qu939Ovo7ARgfG1o=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16948b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=kdW7Jl1g-lJqVFWWLxoA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

On Fri, Dec 04, 2026 at 01:09:19PM +0100, Andreas Grapentin wrote:
> From: Steffen Eiden <seiden@linux.ibm.com>
> 
> Detect machine checks occurring during SAE execution, fix up the return
> address to sae_exit, and pass the vCPU pointer to s390_do_machine_check().
> Forward the machine check details to KVM ARM64 via a new backup callback
> for later guest injection. Prevent host damage termination for errors
> that are caused by the guest.
> 
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> ---
>  arch/s390/include/asm/nmi.h       |  6 ++++-
>  arch/s390/include/asm/processor.h |  2 ++
>  arch/s390/kernel/entry.S          | 17 ++++++++++++-
>  arch/s390/kernel/nmi.c            | 50 +++++++++++++++++++++++++++++++++++----
>  4 files changed, 69 insertions(+), 6 deletions(-)

Acked-by: Heiko Carstens <hca@linux.ibm.com>
