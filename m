Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739846;
	b=1pcXfzRAe05CcMksqHwP+Oj5bLHutHD+R9XsGXB4iuJ5MS6lBth6xCnuO25oAND5b9pR
	 WkJNRbY8+XySCiw6twstolxCI2K/Qn3YfSXXmuNFOQTvU1A2y+QauKoK8jCO8xQhOxr+2
	 5QUp542EwtQX4kU6D/49XM8xCXa/HqwE74BbhTHNiX+ROJGrcBNRf3MmBJdyp7Z3pUCoL
	 KDipysNNsaT6Q/JyyX44ZZDwt3r5bboIUGT5YINyFxY1iskrcr85cc4hjv/tGzyrlhzHO
	 mv2XltR0ap0dTiwHe/pZOGkyfsOM8M+QE0PCp3WvCGkSK6RKLd0D4SkNKYbA9V/chWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A3aiEcf2huc7TK+wN2OLS/SdS2Z4lXcLgmWm23kJFLk=;
	b=Sh6NI2xGHRa4Kbi+O0Sd1Y8awSA+6H0rKimHWI/2Ao7ZIshDb4icIH0jLpyyaPTCf4Gu
	 XpOUrJNqGnTn5JfSzMtrxKxnTOS4/tUidlpBmbTHL0WTqjOwU7HOfVFHT+trzIexLfxXf
	 XTewPIZxWamBFD4AjyD47sjEEeLYQV2v4ICC6SV+JF8kMnPyKLpmeAzC8IO572LCnbFDN
	 CtcQNUHyWIYdvaolNgCn7LKAAEaxI5Sejsu6SNsw0i9I4v6O41i+xKEtIAug2dsf/pdrY
	 oNP9JcLXxEtxRDXj2yoW4J5zrN35hYFx7KX7TBFhNsGSe+XvXWg76BMAKH+yZLOGSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="mv/PyT5U";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DCD606A31D;
	Tue,  8 Dec 2026 14:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mv/PyT5U
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUGr5861516;
	Tue, 8 Dec 2026 14:23:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=A3aiEc
	f2huc7TK+wN2OLS/SdS2Z4lXcLgmWm23kJFLk=; b=mv/PyT5UC7dUevNu7PO1h4
	WcXMcH2IViB9lXD0+WZpb26rIOt/I+XH9nhZJ0fBf7rr15iqMv9R4HwImfAfhlXD
	3ovfxXouPZpr+Uq8e/syBcbGYxChiF0G552GTPcNh8bTb2kihaZJscEUn7B4FyY6
	JdaWlARF5t3FGgKghHo/mDz7xUbSyt2E+v7STHYJo4n/A0QliJjanfxDVSOu45CK
	dQklzdUocv+7gHtMt6pi7RJJMR5Bhir36kLZaRSdnpVVhj1ws2fFxPTPfApbWpy7
	Rj0BZzrwVTtQpQcwLzaGdNko4SDVmU2LBzLvne81fLqgO5//PDzXYI3eDTXkEXaw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3xfg9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:23:49 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYNtw3008375;
	Tue, 8 Dec 2026 14:23:48 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h2gnj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:23:48 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8ENlic38732256
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 14:23:47 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 297795805C;
	Tue,  8 Dec 2026 14:23:47 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B42D558054;
	Tue,  8 Dec 2026 14:23:41 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 14:23:41 +0000 (GMT)
Message-ID: <0fac7c49-17e5-4bb6-80a1-5ce293614937@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:23:40 +0100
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
        James Clark <james.clark@linaro.org>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfXz60WQ31OTFFD
 W+0eGABs7zwo5Y/WwFGdAJf0hiX+2hri+HuXDF7iDvNlZp0tRu38eKINeA4uuAMIhv9m+PPMHvL
 P6r1AK/nk3TZBtH0splPou7se5Ebhf/nSAQBu9Y3lethd+nwx1JujfXE9KIqBurAsVAc4mlLD4k
 gkm8dvI1yJJDRTRLQmVuZenZ7gTBCS/oLmLSfjP+/lMH+WYwg9vTUvmz6wBiJpB5MlG8fWhbONs
 CZfRNMHCT0L/izH/+zNA7lbBuLRCapAKZG8FOr5WcLEX0vjhH8LOhKcznMrOQZC7BpF67cgWqoL
 vlDb3PQYYdnN/zyUptzFdXYRvJK9tDif0IDHNPSIEIlYFEh/kIXfa9+nJTA3ABTGSAT17T8Qc5b
 iB/x7mpuu9qs4/wZeA9Iw3EY5a9gI9D1uVHOM3OjMadzRKbQ6nSFYpWdcS658JY8iy2nyMEathG
 RPxU/oC6IhLqHnNs6MA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0OCBTYWx0ZWRfX31DNCsYj5mf2
 uHM0+m8KqBpXn6zWJoFLdNBiYLUfxH81F2C7AnmvVgF1JVXObIn4SNr4SHSfUvbPQ9/MgtkdZmY
 MvleJF6HzPgyAAXBKGLUbiAVIvKlTK4=
X-Proofpoint-GUID: qtoM5Jya11DlbMl4z3gih-BPgelJbe4O
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1812f6 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=2eAxdOsF0l-v0rxjtVgA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 5FFac7TuEqdibaD0L-5w8gA4fwlmz8pj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080048

Am 04.12.26 um 13:09 schrieb Andreas Grapentin:
> This series makes host interrupts that occur during SAE (Start Arm
> Execution) guest execution not terminating its host. It is based on the
> arm-on-s390 sysreg series 2 [1].
> 
> So far, SAE guests ran with host interrupts disabled, with a temporary
> raw_local_irq_enable()/disable() workaround in the C run loop, and
> machine checks during SAE execution were treated as host conditions.
> This means, that a guest triggering mccks killed the host.
> 
> This series mirrors the SIE irq handling to SAE.
> 
> The host interrupt mask is managed in assembly around the SAE
> instruction with stosm/stnsm, and the SAE stack frame carries the SAE
> control block, the vCPU pointer and the interrupt state (patches 1-2).
> 
> The external and I/O interrupt entry code detects the SAE case with an
> address range check, fixes the return address to sae_exit, extracts the
> vCPU pointer from the stack frame and notifies KVM via a callback
> (patches 3-5). This mirrors the existing SIE handling in the same code
> paths.
> 
> The arm64 equivalent of a machine check is an SError ("System Error")
> asynchronous exception. Its exception syndrome (ESR) classifies the
> error severity in the AET field; KVM injects it into the guest as a
> virtual SError with VSESR_EL2.
> 
> Machine checks are handled the same way in the NMI entry code and are
> forwarded to the guest. The s390 machine check interruption code is
> translated to an arm64 SError ESR in mci_to_esr() and injected as a
> virtual SError, including HCR_EL2.VSE shadow register tracking so that a
> pended SError the guest has not yet taken stays pended (patches 6-9).
> 
> mci_to_esr() will in this first iteration translate all machine checks
> forwarded to the guest as UEU (Uncorrected Error Unrecoverable):
> 
>      An uncorrected error was consumed and the affected context cannot
>      continue; the data is wrong and retrying does not help.
> 
> Lastly, Patch 10 lets perf recognize interrupted SAE guest execution via
> the saved SAE control block.
now queued for kvms390/next. I will handle the perf thing as a separate issue.

