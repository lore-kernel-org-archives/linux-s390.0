Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229473;
	b=bNV+WK7oHx+pSK81DoxlFaMl4+ItsB4XIl9lj5GCu9j+5NRcHyak8z10UqLxg3+NN49l
	 YG/5Hv7VoB4CdT4jBCEaLkJ9cp9MhMgWQRPaA0tXtJ5OfQBUd90BOkC9MI/yxldFOPUN9
	 hPXlsms8zrOilRYqUi5aVpjT1MjfpZxeoWtq9kciNzB5EuamD5k4enl5ZMGgadNdwktC4
	 Q8FEhvrWLuBxX8WynJ8PvALnnzs7eSSx2s8GEE8pt8JX3iGWQnnMgMsU03/kv3uCyn9vz
	 rUM4WndFs40BfJ3EmP9wbb3dAzOsNT25Qjdfx8VqUe4XR7M8idvBBsCMEQA6ZadreOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229473;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xAwvL2Vee05uIWeLJn2Q7udvNIWxF42A832j+vkTc9o=;
	b=hHsgwOjoPLreawVnbgYCpjxF25Smf9/+KHb09Wahs6fuzknKU+TpScvCMR/pqqh0xipt
	 eHwXKzzKxQyush0rr2+N4elFLjD3QAaUlEs6NWIrjuoFKfhxoQ7zeUAD7MaWFI7/0BrJF
	 3ZBXdp02/yTyP4bSUkkgaANNT7OKC2ygvppVlhB8Ac7Z2w0yXVrQVzkRyrbozUJ7VYp6D
	 BTdOfiEho3Ajwquw2wzprPh2i00wBmOP1KQgGvkGyABP2CzhxZyEc9tSFFeJTOnV9VT6E
	 iDwN7zz75wIB0nLes03+H0wyvnevzOwCxUNm1X09V+uwPUxWGau3CRQRRfUhWsFrIpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZlEchqL6;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E28606A31A;
	Wed,  2 Dec 2026 16:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZlEchqL6
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GZhv33566345;
	Wed, 2 Dec 2026 16:37:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=xAwvL2Vee05uIWeLJn2Q7udvNIWxF42A832j+vkTc
	9o=; b=ZlEchqL6BSqqW7vkFI5sJGZ/qaDYmvDgGY+bTezsJNCh4n8hvd3x2ukew
	/VciEJhT4F7VM6NSCuhXonV6LU4xfC21mPH/qNBifcdGQN+O5y+8gfx43iecdFP+
	Wm1ynfOwlRtWjB36WxYHuRGi1zTxfcLsEKQ1j2+B9veHoXK5v4m3E6sf9uyG0oPJ
	lDKhOOYJLgPUq4vhmbYlc819Vwr/5Wn8GkMdZGAcmpGVjUDC7D/hxNGXn9Fvv32B
	AKREDlWebBKNQ4JBhBNMGli4heR62vV9whcukUEiMjISdwAc4DnZiXuONqNZxIH4
	E7X8hZehR1RXQryH0qvLyQqwvGPgA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtau16-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 16:37:40 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EYSIj3192121;
	Wed, 2 Dec 2026 16:37:39 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnnwmc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 16:37:39 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2GbZlq48103932
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 16:37:35 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6583E20043;
	Wed,  2 Dec 2026 16:37:35 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 41B8D20040;
	Wed,  2 Dec 2026 16:37:35 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 16:37:35 +0000 (GMT)
From: Jan Polensky <japo@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Miguel Ojeda <ojeda@kernel.org>,
        linux-s390@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: [PATCH v1 1/1] s390/rust: Use -Cforce-frame-pointers instead of -Ctarget-feature=+backchain
Date: Wed,  2 Dec 2026 17:37:21 +0100
Message-ID: <20261202163721.2587240-1-japo@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: wTKlZB4m1uglXtRrqN4Jx-QZ4UEXgw0b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfXzvwTOqLlZ8kk
 giaqqbc/v0oHhnkElb5l0YUdGqVSuPg/TQyKb2iikzz2s8DpgELCwiXmSsUZm5k14Brm+uJU0DF
 ovdAfsnueVeAUj6+vyD7n8uYpVyCIm6cNx/SrBo7TRhTnuV2ZIL8PBGGYoDohGLfKzLXK7e4zD3
 s25s4u9Wj+RDKIMlLVWBEEUiWTpD3Q1MLG7loUoIgXro880G0lE2rls7sXn+B3ilReT8IGGhRx0
 j5blx2iTSpPgD2Yrr8f/Cy1/9UcFmBI52tUBGqWqAl5BdtXNd0CWRCkjV5bH6sVlEEZZCFwiF1V
 vck8/jHBo+57MYUXSaxQT6jEFMrrphv5tI7i8xJjS+1Hr1z6Tuf6D87C0XZP2+USNqtj9uySz1J
 Bm14cNvok6yy9ndU0XQF6SkdBqdaTdUEGCYNAi1q5U1Ii5paVq8elzQzzB9v/4WTcSkQUNF7ZGe
 XA9Vlef9arDKOAI7upw==
X-Proofpoint-GUID: wTKlZB4m1uglXtRrqN4Jx-QZ4UEXgw0b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfX8OijRaHaSb/q
 NH8Wo2rSZNTOIOa2UjGzZenfdYdz1S45PwT/1sxSxSAZNwqipYs9NoA7LQGBcSihx3isX60UEdh
 +N6mbZP7jeTDiHWSPWrAitN9KH55E3g=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b104954 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=-Ez5TdE009pfIDZhwIIA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1011 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020066

Newer rustc releases reject -Ctarget-feature=+backchain on s390x with

  error: target feature `backchain` cannot be enabled with
  `-Ctarget-feature`: use `-Cforce-frame-pointers` compiler flag instead

On s390x, -Cforce-frame-pointers now enables the "backchain" LLVM function
attribute instead of the generic "frame-pointer" attribute.

Switch the Rust flags to -Cforce-frame-pointers=y. The target stays
s390x-unknown-none-softfloat, which is required to combine backchain with
-Zpacked-stack.

Signed-off-by: Jan Polensky <japo@linux.ibm.com>
---
 arch/s390/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/Makefile b/arch/s390/Makefile
index 8b712cd85fcd..3ec7e6d7a783 100644
--- a/arch/s390/Makefile
+++ b/arch/s390/Makefile
@@ -35,7 +35,7 @@ KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_DEBUG_INFO),-g)
 KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_DEBUG_INFO_DWARF4), $(call cc-option, -gdwarf-4,))
 KBUILD_CFLAGS_DECOMPRESSOR += $(if $(CONFIG_CC_NO_ARRAY_BOUNDS),-Wno-array-bounds)
 
-KBUILD_RUSTFLAGS += --target=s390x-unknown-none-softfloat -Zpacked-stack -Ctarget-feature=+backchain
+KBUILD_RUSTFLAGS += --target=s390x-unknown-none-softfloat -Zpacked-stack -Cforce-frame-pointers=y
 
 UTS_MACHINE	:= s390x
 STACK_SIZE	:= $(if $(CONFIG_KASAN),65536,$(if $(CONFIG_KMSAN),65536,16384))
-- 
2.53.0

