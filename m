Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329132;
	b=ZycTYUVnxI7usZKImS1AAdTuc05w4Y/LwFI/NtD2BMhI9ys3HQqMRedyGGA7o+HZ0lxU
	 h7vb4S8rRignPcBmBcN2hgxZ0EJ8RUUUP6FHjXwDL45hXZbLv1dtEA4PTJO7sJ1qj9fNw
	 YfKpbiy19uf04k9OlZDVCGFDSdi3VNUSKsdsgyL452liUT/jAj7ZpirBbU1W3SFVJq8cJ
	 8vGIP9gfey/l9KKs/XVl0nKiH0DiKz48XVma6Eer+r91TzMGzjE/YmF21qL3IBclA/lX6
	 5nkJOW0dHwisRzxwRFX3YlXiAJeNgYEMLjbRBKSmblTZrUsc7bLtbVFkSPHF2xjiBYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vWIlFdGPzqqS7MvAQ7wn2u1klnI2AIUmzQ5sky3xYOU=;
	b=G8V4dfrgRCX2wVnO48jZLaIO1VbEs7k+J7Vpnaeeukxrz1/u4QJ65Pjft/ZquCbrgU4r
	 MUI9Hkzc+313n597+UW9NuFwCtp7XpjCEajtoyl8fGQxW1IcH8okgu3Wzi8kpMoisPnsF
	 C/w8q3eOESCZlp6wWL1z5UIu73rKRiIx/pxgS5xjhVsqaVAxyCLYgjuDW+g6kweVhhqJm
	 AQq0aquG6egVSEbjwzzSqe5wIfuRNObf2AE8O8FNZgqq5KR9Qv4T6VIXwlst50ddBHbuq
	 ReWK7x1UK1LywUfcI9HRaiufj9KoAnKEw8leI9UJDrR9agiB9XNWtRTdCK8iGI105Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Of9KzMHq;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8E1606A33E;
	Thu,  3 Dec 2026 20:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8E1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Of9KzMHq
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3IYo0p104651;
	Thu, 3 Dec 2026 20:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=vWIlFdGPzqqS7MvAQ7wn2u1klnI2AI
	UmzQ5sky3xYOU=; b=Of9KzMHq3XkPSTPtZhPjk/ujkNGOjTh69G/KSWCtTzNnDR
	rXnL1lI8KzBjWTt7dBXfxjJdPofNrNlUPtJx2T0+CHcaPjrPOQRtpfZBO66qc2j9
	9pdwxuRKuDgchVaRHh/ZWQ18HzwQuuTbpl3ya6oPEo6M8AjAyZsTSR7EpfqMvonK
	bo8jCL9zQgN+tdOi6MdYZ4AIjO06e5jrx28+XpJL9zsxVq8496WhQ0FtLqhe5kK4
	Sulru4Ka+ZVYz6h8B1sg9NWJrE6bbeaTv5uCAkFoAJCKqkcIyM2Xq1gjg4JZNyTO
	FnzFsRIdM4pVJuqjy53uEuA1mtdZEChkNDo6Jamw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf48yyc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 20:18:46 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3IKtvk2008639;
	Thu, 3 Dec 2026 20:18:45 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv9huv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 20:18:45 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3KIfXA50790872
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 20:18:41 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B8F6620043;
	Thu,  3 Dec 2026 20:18:41 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4A68820040;
	Thu,  3 Dec 2026 20:18:41 +0000 (GMT)
Received: from li-276bd24c-2dcc-11b2-a85c-945b6f05615c.ibm.com (unknown [9.111.2.52])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 20:18:41 +0000 (GMT)
Date: Thu, 3 Dec 2026 21:18:39 +0100
From: Jan Polensky <japo@linux.ibm.com>
To: Gary Guo <gary@garyguo.net>,
        Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Miguel Ojeda <ojeda@kernel.org>,
        linux-s390@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v1 1/1] s390/rust: Use -Cforce-frame-pointers instead of
 -Ctarget-feature=+backchain
Message-ID: <axHOn0zBYPZVwam_@li-276bd24c-2dcc-11b2-a85c-945b6f05615c.ibm.com>
References: <20261202163721.2587240-1-japo@linux.ibm.com>
 <CANiq72mbU5Tkb9BW4W2UNa-aJR+W6R6w2Gj5vbsq_2it0JyVWQ@mail.gmail.com>
 <DNAESICFLPTB.1WNSVCP5H9PH1@garyguo.net>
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
In-Reply-To: <DNAESICFLPTB.1WNSVCP5H9PH1@garyguo.net>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4MCBTYWx0ZWRfXw0FzuUYG7idM
 SAqftKhSJCmCNFcDakQqsCpxjtpzuJ2pcdhJGe3Jj2OWMgCLuhVU0giCtRv1LPPUVFWzTjdvOQL
 PbmVwCGEHY2z7hIyF8Ae2j2PWgmoC7E=
X-Proofpoint-ORIG-GUID: PXrKxan-lbuV6_KKNhgH5EhY54mtB2Wy
X-Proofpoint-GUID: Xkzy1ybO9BqcLS_mzkBiS_1Ygeq_8dCs
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b11cea7 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=vJcAqHUBEq-wpe5GC7wA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4MCBTYWx0ZWRfX2mB445ooUjQI
 fKmWD8DfWgVh85CZmP+/3mO+geKt9922MgO+/YefF4KZT7Sew9I6GmpDaeGm8+CFZsRpxWojnBP
 g4RjCMPoK2G8rVjDOFNm03y/vA6m64UE4QUzsdM1nXMeWQCMo4BPVyW2YIyQ9lF8I8syoT/u/eW
 o340vi4EwOiAnVqWE7GxpX1p6ljADpaDFDMSb7+iaRYESBZRTJCSzmfPJzHRpxch43/y6dPEX7p
 88GS5HPHipgs6dTKLtruNOTdFwETXsUp7825aHac5MUUg04sMCE/vnXck55eTLEq5UiVKEPaIeE
 83T1qK2ERq7E8EIrBE2ID5jeSYhhjXrVv2qcBSaEEf1weiOO4PJR+4S44MRdcltoor7e63E/abW
 faaHgG80CFOB0ATuk62GTOoB5qS7SdNLzO3eIhrS3lEMvZ9dU0n/4bUbazUKRKC2F9/h8HcCeYj
 FQjEfb17p8Ehuq6HEfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030080

Hi Miguel, Gary,

thanks for the feedback.

On Wed, Dec 02, 2026 at 05:05:23PM +0000, Gary Guo wrote:
> Or switch on probe so that as long as `-Ctarget-feature=+backchain` is
> accepted then still pass it.
>
> We can unconditionally enable -Cforce-frame-pointers.

Right, older rustc releases (1.96 to 1.101 for s390) do not enable
backchain through -Cforce-frame-pointers; that only came with
rust-lang/rust#163315 (milestone 1.102.0). Passing only
-Cforce-frame-pointers=y there would silently drop the backchain, so
a plain switch is not an option.

One way to handle both is to probe, so no version number is needed
(and it also covers 1.102 nightlies from before the change landed):

    KBUILD_RUSTFLAGS += --target=s390x-unknown-none-softfloat -Zpacked-stack
    KBUILD_RUSTFLAGS += $(call rustc-option,-Ctarget-feature=+backchain,-Cforce-frame-pointers=y)

I tested this with a 1.102.0-nightly: the probe is rejected and the
stable flag is used; with a rustc that accepts +backchain, only that
flag is used.

The downside is that rustc < 1.102 keeps printing

    warning: unstable feature specified for `-Ctarget-feature`: `backchain`

as it already did with the current code (see the discussion on the
s390 enablement series). The alternative to avoid that for good is to
raise the minimum rustc version for s390 to 1.102.0 in
scripts/min-tool-version.sh and pass only -Cforce-frame-pointers=y.
Since s390 Rust support is new, few users are affected, but it
means no released rustc is usable until 1.102 is out.

Do you have a preference between the probe (as above), a version-based
switch with rustc-min-version, or just raising the minimum version?

I will add a Fixes: 3f70ebe63858 ("s390: Enable Rust support") in v2,
as suggested by Sashiko, since it points to where the flag came from.

Thanks,
Jan
