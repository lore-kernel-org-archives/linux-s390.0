Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223891;
	b=5kVORZxhlICY3CfX3MjkIDVBtIb7q3iLv4qZCP+X9hTCyLyiYqmou+SLOdO5Y0/Z6HvL
	 IJDV80pwQH1QAzLFqdCgRng015WMheOpF+KFxbGTvGhbOmBr08mdVutLOImzkG/bCClpn
	 4rJU1n4Sv5ydQbC/0uxxUkZX/pGeh/FjSaUxDCDz0v1DFlXOQU+NbWXoWsfdZgOo/6l6y
	 CFn8xOqS6T/uKjwxMFD0S/LpzPcfUtKDdEimlydIXe/0x1ga7Fb4+2bPYcdnE8aInwT0W
	 nb634KmO6bkS3NjgMjkJYwiM30v4lqulWfsvgwmziOLp/YzYpbEfRyDq3fIZzSagPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lyhHqBcwoSD3jKKL04qFuP2jK1qJmtZ3r45QonEzxDY=;
	b=aXOwonbfPLY7bCGLi8y4RyoZswndGcOobcHywtA8bxNiVS5Y5R2QtvcPHag9bH1DliHw
	 4SvMsxJPa1miWDU5LTSNkh+L40RRMqARiHVi5cWfGB17a9Y3j3oEC0vDYi4IB9Ko6BeHd
	 fG/KqoqiwgRGXBJIHJSgZlnyRMG/7ZSev/LuYJjtAYe2IkulVCy9ZJDKlYJN2/awzYGXE
	 ZgL3aOrosAl0OvpAV8lLXQxzatjf0plw/FCXxOCQPnN0NT4pvDciZoag84Xn1cHoYQ7M+
	 MqY4zRu4uIL2nCtJ0Be+komgDaYHHi2+F0Vx50VKyd7hZsmL2o/1nTqvueMloJCQfLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dC4fceTc;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82DE606A31A;
	Wed,  2 Dec 2026 15:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dC4fceTc
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EYckW891861;
	Wed, 2 Dec 2026 15:04:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=lyhHqB
	cwoSD3jKKL04qFuP2jK1qJmtZ3r45QonEzxDY=; b=dC4fceTcS9+EyNC93+Sfnt
	Hxnr2ltC0zI5uGkmMgvmeHk5T5fcIcKlsxnlWtdMcPCa8lKAHTIXBN8ed/rXZHlG
	CvdbuiHh7FvYLAHV9ub0DbS/CNfqoY9ePkPy6RRfWf0Zk1rz/Ui2fB17uLPCioEi
	IzsdHT8EHvvF7gy/pIlY9GlLNhv7z35C83Q2zyWAry4yAwwMv4MMMGXJLqbD6/Ey
	UCgGJv0fC/CYxElEehyytr6tVCTrSWgyTJ1WfPwRz7SeyOxuOyfnnzJy8ibYILew
	mVrYPCEdN37czeb1tWcPKRA9424apKjyS5Zd7gXli7FgyDJKAsdsUvi/mnYYrB0A
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf42ej7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 15:04:32 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EYKwo174543;
	Wed, 2 Dec 2026 15:04:31 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv3x5r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 15:04:31 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2F4RFc46399812
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 15:04:27 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 82DB420040;
	Wed,  2 Dec 2026 15:04:27 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 305D02004B;
	Wed,  2 Dec 2026 15:04:27 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 15:04:27 +0000 (GMT)
Message-ID: <338f8588-7e9b-4486-b4bc-1e3dfafecf6a@linux.ibm.com>
Date: Wed, 2 Dec 2026 16:04:26 +0100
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
Subject: Re: [PATCH] KVM: s390: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
To: Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        Dan Carpenter <dan@pereq.eu>
References: <20261202-reset-v1-1-7a0cd3726655@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261202-reset-v1-1-7a0cd3726655@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXziFBQ4ZJMKeC
 NZFUsAu9YHbUxRdOWDtSV2M35ZBWhem5thHBsNQCDw/MeeuhN6aG34JGdvbe2ONtLukVtpmcb0w
 YpMDYeXT1NkzkoYaUYA9Vfiyk+BwUH0=
X-Proofpoint-ORIG-GUID: Q10tXZqUbkTaLWqgUTsJziU7ajPKcg2i
X-Proofpoint-GUID: Q10tXZqUbkTaLWqgUTsJziU7ajPKcg2i
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b103380 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=9T-HPDOZAAAA:8 a=VnNF1IyMAAAA:8 a=9LhL3ESmbPmpKSU2rpUA:9 a=QEXdDO2ut3YA:10
 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX5Nu2mwQuw2QE
 N52BNVXBaXHHdpsZ4YZx18fAyYFFpSkx2V3oKL0wqe9q2tT61jEk8qXFGC5H2GH6kxjSlNV8nD/
 XYnvy4LfWuUmP6nrGn3cpzpuXxL+nmRxi4JsPE3yB2NzUkRr7KHibh33lrtYJ33r+CcBDgmEbio
 THUjG91SBNdCwalsWIggqCK29TF3dJ/fptFesRR+vWXYLyj4zkeJXvDgkOjGeUk5Rdg8P95zRUc
 SKztFS+czTcPYEX6veMpp6POOU/hBDfW1NVtf87tNTZthHDhVGhDvcLsQIQvOI2rHqgfz7AHyXO
 2gOFVBMjbTSc8Uv6/L3f/ukkf9TOFNgTpLa1v3ny2SYiv7/4qXw5wmn+z/W/c+NBRE8IpYEuQKt
 dwhPFBlXYKT4g/oYYVOvjZfkd4PD2I3CKM36VJOkwAKXhKkGFlZk60M2GXbJKGxc8SRxKUEYq0z
 9cIr0+nFhr3LgRNEYRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020060

Am 02.12.26 um 15:20 schrieb Steffen Eiden:
> This fix is a port from Dan's fix to KVM/arm64. See Link.
> 
> When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
> completes it.  So for a read, the next run increments the PC counter
> and copies data from userspace to the destination vcpu register.
> 
> A reset should cancel the MMIO read/write access.  Otherwise the next
> run will copy memory from userspace to the vcpu and increment the PC
> which skips the first instruction.
> 
> Clear vcpu->mmio_needed in kvm_reset_vcpu()
> 
> Fixes: 0630ce34a00d ("KVM: s390: arm64: Implement vCPU IOCTLs")
> Reported-by: Dan Carpenter <dan@pereq.eu>
> Link: https://lore.kernel.org/all/20261130-double_exception_v3-v3-2-864856664b26@pereq.eu
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>

Thanks applied.


> ---
> @Dan: I copied the commit message word by word and the fix on our side
> is very similar to the one on KVM/arm64. I hope this is OK for you.
> 
> 	Steffen
> ---
>   arch/s390/kvm/arm64/reset.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/s390/kvm/arm64/reset.c b/arch/s390/kvm/arm64/reset.c
> index e4cdce1dbf9d..45785da3396a 100644
> --- a/arch/s390/kvm/arm64/reset.c
> +++ b/arch/s390/kvm/arm64/reset.c
> @@ -59,6 +59,8 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
>   	if (current->thread.kfpu_flags)
>   		load_vx_regs(vcpu->arch.ctxt.vregs);
>   
> +	vcpu->mmio_needed = false;
> +
>   	if (loaded)
>   		vcpu_load(vcpu);
>   

