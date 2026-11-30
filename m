Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046333;
	b=b67u+CKsJCP8NP6snjcoDj/FrXheAwIV03x424pqAzlgFtNVSiapYNbIvulkFp1cDPg6
	 VYsxL1BVZLimXJVCjOqDJoffkjCjjJ1fF4d04+wpVCB4VnqUcV1NLJbZD8vdW8kzimXVV
	 yoHTB/GyHnbc2dH6VfNnbmVD66HDPt3IX0Xu5EF5eN5f6KuhHwKaSPKcbE6w3RtkMmFqM
	 VrmwXnOw81etQApI7etjim64ECnDwKnhsSCZdwG+nM7PrBDTXi0onok0YXWUW5COGSQqX
	 DWmHMY8Kk+1tOQlNLAm49zs6p22DsNEAYnlCszZHYgt5sHsHERQIkwqd1xnqOb8/fDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b2/ejAbWYyo0jjn9hrVChbALYrpwQxDcKOsL7LqbQVU=;
	b=vchqSvhvx4pxzFuDmCkq1uBQJ3XvpAMOGCAtPkrQqip9UDQSTaA4021rg+hzoBQFF9xw
	 oR4angEtaGwyEpDNAcBnkvSOn7GPRfkHSr+g8r+iY5iL3NScCv1M0avh+Be6tcgl2Mljx
	 FZBVGR0yAws1931ayC8nisrURHqLCGIuPjkvl4jpf/jClm22gMwGg6EsP/9n03F1r+7rb
	 mEXkbGkXOMtMzrPPTxXkidBTggQv4w0R32KiG6Ax/z5de1juGEkR56xGD4LhmELfpvTLK
	 b2I/RH5gjlUk3ebSF7oW3cVMb1zm2At3wRi/m14wzmtMVoiGcIcP9n4KKgM+6V4bWWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V1HfFCG5;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC5D606A32F;
	Mon, 30 Nov 2026 13:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC5D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V1HfFCG5
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDYocj3236746;
	Mon, 30 Nov 2026 13:45:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=b2/ejA
	bWYyo0jjn9hrVChbALYrpwQxDcKOsL7LqbQVU=; b=V1HfFCG51CjjCTJemeLTp+
	N5agSZQsV7JhByfFuO8USEx7IGvYUNYkjJhcBoxZRVbYtoN/GkcHm8HT9IdKyXpU
	L/tQh1U4xaNWDS4jIjfFmz3OL2NZktAQSR1b9eiIMu8GNOPeKX6VuLda4o7yO6E3
	p0QN1G12qr1gTEoi+SzucxZNhQWakvJP8jCF+YFmzQG11kifm40yAh4/rZQWEUMs
	3HkHOhQgoE676akHVt41Qre/siv8qHN4nTz6vpFRmPL1+6MS6ojS4wgmGAuq/Nat
	8vUKAH/qTE0nFp67DnNXR8xLz6Jg71ul+hvHlM7dLvUDYN5iBUPHBBvaDCXBYHPg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck7wy4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 13:45:30 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDJpLp1148988;
	Mon, 30 Nov 2026 13:45:29 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgn0uc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 13:45:29 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUDjPAH48234820
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 13:45:25 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7871320040;
	Mon, 30 Nov 2026 13:45:25 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3B3F72004D;
	Mon, 30 Nov 2026 13:45:25 +0000 (GMT)
Received: from [9.111.69.249] (unknown [9.111.69.249])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 13:45:25 +0000 (GMT)
Message-ID: <12ca1b57-87aa-44b0-beca-531fb0b037bf@linux.ibm.com>
Date: Mon, 30 Nov 2026 14:45:25 +0100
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
Subject: Re: [PATCH] KVM: s390: Don't kick vcpus for floating IRQs that are no
 longer pending
To: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>, David Hildenbrand <david@redhat.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org
References: <20261130091704.1566209-1-borntraeger@linux.ibm.com>
Content-Language: en-US
From: Janosch Frank <frankja@linux.ibm.com>
Autocrypt: addr=frankja@linux.ibm.com; keydata=
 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
In-Reply-To: <20261130091704.1566209-1-borntraeger@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX5tkZWKcIaSZD
 DFX25n3o0MHElr9+ZBYM5TDMzXg2Yhe9EnqSWhaFpCcWiALRt+TmVP6lCX3t6HCMS+PkzrTuDqq
 aZW3yMAFHoyY5u4n6/4bj1DJGMAXtDU=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0d7dfa cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=ylrviNrluA9MVdSRSV8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX9/2cWGWdrQrR
 LxXmrjZd7EusDz7W9QjvnkoPeCDBVIlgTaENhPuW+51weA9Kcs4ckPePLohfomjsW2MWNA/5nMZ
 6rbuIaLwvDrWSg8/1sZaTfg83Oy71gaNYef1Pmb2XyQ9i+gWwUdgN785r6u7jI+hyuUC0ZsIiWt
 I2b+ErGnJQBdOopWZIJ48THpxCfNzFFcwgW5e27Cup2sGFLZzpnChl86YO1ZXDEacFkjftyC/DD
 8D/3jAQ3JyTu2Fy/ieNyBdmgTr/Kh29eyjFEyFuPDO3w7eS/OyyjRUijibOg40OU0w6qq4p59eR
 Uh+IMEFny4fWw4bu7MChBtz5qW4t+HDFf1LQViVGjVsNKHL2TuefYzMWHVsXDBaFBFqDZ+vYc4t
 oiHzuJ4E+vrio5Up0w++JGW9HhNnwyMJWhxyV+B/0+NpUiv6C7rclEmGT7AiW6A9CGh+arfNohj
 5QfN6wNAUXt40WFioZQ==
X-Proofpoint-GUID: 3eKDXvMrtKMsupKa6tU1AQjOuDJ0EfkL
X-Proofpoint-ORIG-GUID: 3eKDXvMrtKMsupKa6tU1AQjOuDJ0EfkL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1011 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300054

On 11/30/26 10:17 AM, Christian Borntraeger wrote:
> kick_cpu_irq() searches for a vcpu that can take the injected floating
> IRQ, starting with last_sleep_cpu, and, if it does not find one that
> is suitable it wakes up all vcpus to avoid starvation.
> 
> For GISA interrupts, __inject_io() only sets the IPM bit and the
> hardware may deliver the interrupt to a vcpu running in SIE before
> kick_cpu_irq() looks at it. The IPM bit is then already clear, so
> deliverable_irqs() returns 0 for every vcpu and all vcpus are woken up
> for an interrupt that has already been delivered.
> 
> Whenever a candidate vcpu cannot take the IRQ, check whether the IRQ is
> still pending for the VM at all and skip the kick if it is not. The
> common case, where the last_sleep_cpu guess works, is not affected:
> deliverable_irqs() has already looked at the pending IRQs then.
> 
> Measured with a 12 vcpu guest doing 4k random reads (4 jobs, iodepth
> 32) on a host NVMe attached as virtio-blk with 4 queues mapped to 2
> iothreads, all QEMU threads pinned to vertical high/medium CPUs of a
> shared LPAR (function profile via ftrace, so absolute times include
> tracing overhead):
We're getting closer to a sensible solution :)
My tests are green, I've pushed the patch for CI coverage.

Reviewed-by: Janosch Frank <frankja@linux.ibm.com>
