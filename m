Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734490;
	b=jiLPU0O2TAGAM1rt3ggzP/n5YPVjZXijqaiw+c3q5E0ebj/sw9Yx0vfIpKccZrDsZNk3
	 J8val9Mhyuzg1lJOvh959jGQpIQ7BiDlgthT6OgoQxwnIjBH+4Ycn1lGEoQsBnf5ebLZt
	 IMMi/6sVJTqCpHh39YnxN/R6dOYClA9MfFw8od9H1q0kzz9HA5hEs2vi2I6ErUy9xJNel
	 39SBekx+Q7o0Yo7/rEe9ybAD/4O47eFW2uyQetuqxowR8lg7JDaYJ2/17KYrADOtbXL6S
	 123jWDPChF5pHSohbMy+1J/1IFzAt/sVCRwmcqU3avL+uVzphN8W50fJIimmBM2nUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fPyJ6xFzWJiDhpAKveb7Ol26e7hyodFBfsTmlLPILO8=;
	b=tuKVHAPyeJDYC0EBjC1YlhjLX9Ol/HfAF8xUWZgwHCZojgHguxmGFt7f8SzjLlS9fRRG
	 el4UvFMlh8g8xMg2HvmK3Y6SrG5i8OTyODvRc1hBwqf2Sz+AizVRGJr8dRP+BkPtE4c6U
	 URh+zi3FdGRNT3APN/NvTNycvYYfNfYUhLZlV8jZjL1Z13mfsnc1PSu3/ih8vBw1Yb1sx
	 z7UgYZFAdXhKUHCVoA8C9FBP3IAMNwESY3XjmxjvG/9FNuoMRLh0se415J12GJkBLirEg
	 14v9voWz5wNULaD/yw2+0Bu6eh3udnSaJFu88gupXLK1g1WriWcswgZKWCPuxSp2a6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BRQlyD7Q;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EFF606A334;
	Tue,  8 Dec 2026 12:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EFF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BRQlyD7Q
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUD8M861431;
	Tue, 8 Dec 2026 12:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=fPyJ6x
	FzWJiDhpAKveb7Ol26e7hyodFBfsTmlLPILO8=; b=BRQlyD7Q/NBmA36TAdvEtG
	HA9yy0Sj0/llUHwqgC45gCjv+OfT6CesLrqAHwHa4gxCfaU4dJL8cwxQkZQZUPMx
	kSYyyDKDf3OUNpQbAZ6pKvm553EXW/hNsEs/fhPXljmLtsqI5IiSeoilB4rGhhWI
	SyqVFh0AwgWZre4rCIwV6CTrkskALYa33SuCBx17OG4X6xsqn9sackf2BQxRSIhW
	VMMuuwMaoyNhK9VUXie3vygf3zirhIJB2o5Jji3WoL2qsGMwmZIyevqToaDV1yKi
	rwUdBAhetoCDs+BunT54Bz4pYD29fh3kDEzSTvf9unq9o2FXDF0BgaLA2MmiLqQg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3x3vs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:54:34 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYKeD1043675;
	Tue, 8 Dec 2026 12:54:33 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehaa9y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:54:33 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8CsWGv34865696
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 12:54:32 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1430358058;
	Tue,  8 Dec 2026 12:54:32 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EA2D158061;
	Tue,  8 Dec 2026 12:54:27 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 12:54:27 +0000 (GMT)
Message-ID: <014082c6-1646-4b80-abeb-c36e36cb8e6c@linux.ibm.com>
Date: Tue, 8 Dec 2026 13:54:27 +0100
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
Subject: Re: [PATCH 04/10] s390/irq: Add kvm_exit callback for arm-on-s390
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
 <20261204-host-irq-v1-4-a8387ee8a380@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-4-a8387ee8a380@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfXxKre9/RwjsU4
 9ASk6I06Uc2E3cm7a2H3Xj2CYY/7WhkNgeQTjdSNcjKhqH+6V4eScBAxdESjd8+WKVpxpNaEK9U
 EhOO2yg8lFEoyIGXudXy7bQlA83cvlPi4el3TIdFLFFUFGrl6KP9jjXN2Pqn8f/wmQRmbzTRFLF
 qU6JYJG6dEApMhTFAGz4x2AbA7EwZUfvHQzEj31alAui0EyiA5O4o2J6YfnTEn1Oj0ZDrcW3Jy1
 4m4wlaELwQU8EVW4l+mO6I/7vKfzy+1hBeEWquK5PMQbymja1s5WtfGgpHWRMaWBIJ1pul4jaXI
 8pLXpxon0BJqrAuG4gYT4NYnNttRAle0rIWEba69DDuTQQt/0Vc+3wE1B2+ZV032MQCwf5o5Pu9
 Fu7Z5N01Jr9t0QMS5V4XPqKM4ZHibQrwqsfkXeVuXg84hJz6byiG61+D986GZ7wB8DRWbxnTnsl
 JxXEyal+EKrUnAwEvBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX8ms8QhX4P/xQ
 ceHrquujEMbyvbW+Zz9QcTPeJuhKm7zo17QYCbvhWedPPCAcWIbhmHLOVvn5EhB47xSnTLWEDp1
 nE5yRwoVykL3RGF0AlG+GF/GcY0uaSQ=
X-Proofpoint-GUID: _ZPNEOfRhtq9zn9TPyKyAEwptulUGnoe
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17fe0b cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=vaNFE4HVncqdlgqMgKkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: foThS-nQ0XU0fMJ_ZHSyXQM5tp7jkCi4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080042



Am 04.12.26 um 13:09 schrieb Andreas Grapentin:
> From: Sven Schnelle <svens@linux.ibm.com>
> 
> Detect host interrupts occurring during SAE execution, fix up the return
> address to sae_exit, and extract the interrupted vCPU pointer from the
> stack frame. Pass the vCPU pointer to the interrupt handlers to invoke
> the new kvm_s390_arm64_vcpu_exit callback. This notifies KVM ARM64 of
> guest exits caused by external or I/O interrupts.
> 
> Co-developed-by: Steffen Eiden <seiden@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>


