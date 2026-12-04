Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386069;
	b=yUYC5aB8YfAsBa9/bDZzpgoJDI7a8+huC8CWPObpUZ7C2yD3DrI6vMcl6n9KhGLY+UuN
	 n6JlYPIdER1E9PlaYI7l5JyKXKu2aJqLz9KZ88CJ9uxU2lXedfmbIqq7Y6NNhmPaG8YU+
	 xNjjDsBuiOTmNW1v5BmrLfvHme85ZVJf4PffwceJQk3Dn4h/MkYGYmU7/uY1b9duZFomL
	 hSef+lrTYc8DGU3Mde6nsz5+gossWqX5oPBTVyhv/bG1NnxkfzWAUp5lkl+QO5G+UGGa4
	 rfC2WyOdTuY6J6Le1B/vLwAtgceE6nvvSK80DUQhNjX/rs+TAt39CAcbq45W6pf8GmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jwNnRlHyfykAxJ7HvAiCfSOrqRySSbfEy1AndddsSdc=;
	b=0AgCOab1Xn+3FcsO81vTQlq93pMgBprgt1C5u3uHKKPYcJAWrjy1dkd835GGGUHl189t
	 jbOCwpCjjJY56EKvQs+o5OBAh3ba2v3bClPm9I1RtptSj61BpjEqM8Fx/Rz2VKsg2o336
	 9wx/AHuhNNKeWfvNmrNGzhbXBr/ewQOsyDSQ0SjmWL76x1dN0O4XOA3z02o3UZrlRFWnp
	 M5Kz3+ym9AwaWfDAnlSjdpW6DueRDUk/I8tnl9FWBgXwVGe3nLsU6JU68xqSdyuwAEkhc
	 SBAwweEU4HLXk7g/peQm0BNEfe4naBiwPuTftP1wREXuNLVUxEMFxINzLcvJmbm7zPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rKXRU+Dx;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC22F606A322;
	Fri,  4 Dec 2026 12:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC22F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rKXRU+Dx
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYWw52008321;
	Fri, 4 Dec 2026 12:07:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=jwNnRlHyfykAxJ7HvAiCfSOrqRySSb
	fEy1AndddsSdc=; b=rKXRU+DxIRg4+Ygmlbch3ibpmAL2k7CrDiWrpsvTeeJwSc
	h4gW92djAHVWzx04SYOYa66OFDtQFm+6X+g4iUCr9J0KTQ3LWdMRuIH/ATX1svqZ
	HYfPFD8qiZ7vMFFK5o8lyPDx8UbISZwzolqnJT74isWh3jeKC1dpU62K/ASFG1QG
	ZVP3PeLQ5S7RfzOQXQNY4vJKJWQEb6D8QXfBB+TNnLSNLlKwGx/obyybCpW0QaTu
	GFJgCz+Y6GkpmWMmngavIV7bhfF22k9B5t4JPctWUlpewaz+93CNjzIJZ6Cjpc/s
	oFKh1Ch6VjKHap7q5+3pO8MLJtkrmCc3akIVI9jw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgesf6h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:07:18 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJKRo3120316;
	Fri, 4 Dec 2026 12:07:17 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbngghpp6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:07:17 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4C7DdK30933406
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:07:13 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4994520043;
	Fri,  4 Dec 2026 12:07:13 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4D9AD20040;
	Fri,  4 Dec 2026 12:07:12 +0000 (GMT)
Received: from osiris (unknown [9.111.44.9])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 12:07:12 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:07:11 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH v4 13/25] s390: Read/write ARM system registers
Message-ID: <20261204120711.18582D59-hca@linux.ibm.com>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <20261127-sysreg-v4-13-a6318d18aab5@linux.ibm.com>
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
In-Reply-To: <20261127-sysreg-v4-13-a6318d18aab5@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX3fdbkIDKhIC0
 ZjI9ReEpoB7FdOhDacr4nXqASFEvh/BYwxCM2lG5056v3DHjHjJEvLqfBF0DG4fuiLvfmKJl4Le
 vvdu1OikTr7mm6bfG676TO3eHwTvawNybp/EWOzrzmqR6GXqjDB5qYgTdnjHZ95kBftyUjw9s0w
 TzUhA/LRwN82JCu9EotxgPTNQLfVRV6QV+Jf47GlINRUvnPE0GeRp5x+v+Kk2NyCgt9ADrFadHN
 dV205Vxv0DFQquiDGnE1RCv9PGks3jx3IzyXHE9H3//kNwQYtQGbI7oc1san0nNOBtLpfKgM7GD
 meRBfRsQi5ceCK8D1vRB6uwgAE1WSveqjEhTxCQt67znNP+8w7m1sDbFYPiLI69VmKz51f44NIh
 48Wx6e+Ki5H0mKbLAcl26BvmJ0alVoLm9CZXddhrS1Qh3HeRXhaTzP3kHMCh9Da0RnfussAARu3
 wzfG5yAhX9IJd2v/D0w==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12acf6 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=L5Y8oHSjLtEFKCG2u0wA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: dtQIteZmcezLihesLEoNmgSeLGipOXOD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX2hcZdVdfu9Dr
 BiSCDKkUGxWnehh1mJWWD3OQb8dtLhcVQPElO7ZoIxr2K+Hhvo3KHNcOYG+5bmmomiIy7USjrrL
 /LXrGihLhbzd61Xtt38CZFjgmphtJ0U=
X-Proofpoint-ORIG-GUID: dtQIteZmcezLihesLEoNmgSeLGipOXOD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1011 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048

On Fri, Nov 27, 2026 at 03:22:16PM +0100, Steffen Eiden wrote:
> Introduce Extract Arm System Register and Set Arm System Register to
> enable s390 hosts to read and write system registers for arm64 guests.
> The new instructions use the new RIE_H instruction format. Add assembler
> macros to create instructions in RIE_H format manually. Add Support for
> disassembling the new instructions.
> 
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
>  arch/s390/include/asm/sae-asm.h | 45 +++++++++++++++++++++++++++
>  arch/s390/include/asm/sae.h     | 67 +++++++++++++++++++++++++++++++++++++++++
>  arch/s390/kernel/dis.c          |  1 +
>  arch/s390/tools/opcodes.txt     |  2 ++
>  4 files changed, 115 insertions(+)

Acked-by: Heiko Carstens <hca@linux.ibm.com>
