Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288591;
	b=lhq5VApIFTOSNQW4CP9NrmVTxs3TC6MeRjsQd3GGNSfN6ZFCAZO37XtDDRjxpReoQTh0
	 vEcGxJu6E9WBsdk2LtLN5a+2359OYtYhYMUGZevNnFk2cDTbypB8EKcFywUEVrpMEuvZ2
	 EsPBaJRjHG4Qmpy6+opBXSsVse31OWHVcyJROdknZa8vLAB5Ai4AgISgGcVFP1wcHROtm
	 cOUDji6HILdtmB+UbPfGrTHWxd6ucedvSlPlgUyo5jfrx14VhrZLrqSZcfeXCr/GJWMUJ
	 58TL+3f0vCrrzcsS+lTj06C/hkbyxhvNBmoxOTU33e/ML1OyfbVT6SoZDWRM2KSaIjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BJvGWfVlGk6Gbe0Q7KgBiLTqjw6Hc8P/wqS9ePerk38=;
	b=hQUqAK7tP4EK7l/ciSGfMldSNCU6r203unqfZMXTT8aw9mNeKpaTEjjw+fyEubXCERfQ
	 fz0BCaqUgHo63LEcQjmq/1imcmausw3/TDL6cxIcrGVfUG3K7y1KcoxdfZUnPls2N7s2o
	 2oYfMPGAJeN0VLHv2meEBEEk2FgJcHE8Yj5IUGEh4aiTHxQcj5QT1CHAurIQ76W+Sd1eu
	 byB1vI4AgOwIZeH3YpoCdyfG9FtiNQbjhkhIxcmNh0b65RcbrXRT/5wbTfM5Iakv7sdb8
	 Jn1XsjhXunFS0JSiz1s1kyVG8BwoCM5Fk0FsqmU+4XHmukc31DlAwAvl79I84GEjUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=n7MTau8C;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBB8606A683;
	Thu,  3 Dec 2026 09:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBB8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=n7MTau8C
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3756Q92738337;
	Thu, 3 Dec 2026 09:03:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=BJvGWf
	VlGk6Gbe0Q7KgBiLTqjw6Hc8P/wqS9ePerk38=; b=n7MTau8CDe4Bhspp5FJ6HP
	2vtG0UEsb5dTRNxwEWDLL35arWzOkOh52ZSH08t3htQ2ntOTvaSeuddhitccYK+f
	WbIH9COkRpw9acjtADRxg4suUi9vKGa5aitcvM9gJuNa2eRTt74CfLqYbCUnDA5Q
	+z7eUh0K3QXjULEdS927G9CuhmEXYYMjeAyKtbUMZMEFqsBHf8b3TQi4wC6L8XLN
	gbz/yZjLQnqERuvpZXABXWyWxXfFyPdOh5j3v2MV/YpMV9oRCg6BUSe48BRv3kPI
	p8A4ks4jGrZXdAN8CcjVxMklJjAzg/83kLZ7QiyUcFyUnGu3oiDAf2A/XTbykzlQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkue48t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:03:07 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36nQCf1233374;
	Thu, 3 Dec 2026 09:03:07 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv74y5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 09:03:06 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B39328E51773872
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 09:03:02 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BDDF92004B;
	Thu,  3 Dec 2026 09:03:02 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D3F82005A;
	Thu,  3 Dec 2026 09:03:02 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.68.30.136])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 09:03:02 +0000 (GMT)
From: Timo Keller <tkeller@linux.ibm.com>
Date: Thu, 03 Dec 2026 10:02:42 +0100
Subject: [PATCH 1/2] s390/uvdevice: Fix UVC bit for retrieve secret ioctl
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-uv-fixes-v1-1-3c605396591e@linux.ibm.com>
References: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
In-Reply-To: <20261203-uv-fixes-v1-0-3c605396591e@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Christoph Schlameuss <schlameuss@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        Timo Keller <tkeller@linux.ibm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b11304b cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=7spcztsbBvp_KE79rFsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX6VDEQMmCohmV
 nOR9s5wGg/EQe3kFXT1WaUYD0K6iv5MA+twuqztq8UGKR/0bZmKG6is4Lgok6mDImxoTdLDrIzK
 INf+yZkfCo99SOu6tCgDLtFt6D8Y73YiyR5HJ/GSUNxHWO7NpCwYYqbC4IK1GM+7EDt9k0LlOCj
 cGZng5GepTMw5d/PsfitBiPoNlSQRgKBzlmlIlgSnwW7o6UJW+5pHp6SBOhCcGETiAxwFNJs4QN
 amIyXW+IKOhFhu9nxPyEJWltvs4xrY/CmPvGIGxsIwfC6A2aTY4tEa13dqZWRAYjssQaJs7b5cB
 XzGQgPC/gC1bpxbHhGz4qN8izRJSRytDlvhgIWWsc88Zwv43Ggn6oEa9RKsr2xI0CE8pG93WmQz
 Ny7HcshrKRqTd8DBw37qgbqP0qwlx62IE9y6RbiHEuH+7MrHcD0PUdMHfvgK4i7BKvozqOMO5Ip
 2tBpyQtayxQ2qefwnTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfXx2Zunm/oiLlh
 F2gHCmDaxIqysceFKIoqZzvsO/W9gcrnUQYSOubp73Hl8qa98LajJNO2UBvTZbwV1jc1IbJ/jmR
 MFtpvVr+7RGzoKfznwkw7VdlOIOJ0kY=
X-Proofpoint-ORIG-GUID: Py_qwyio23SW0JGmh1BVRvYce1LkPyBk
X-Proofpoint-GUID: Py_qwyio23SW0JGmh1BVRvYce1LkPyBk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030034

The retrieve secret ioctl is mapped to the retrieve attestation
measurement UVC bit instead of the retrieve secret UVC bit. As a result,
supp_uv_cmds reported by the info ioctl shows the retrieve secret ioctl
as supported by the Ultravisor based on the availability of the
attestation UVC, not the retrieve secret UVC.

Use BIT_UVC_CMD_RETR_SECRET.

Fixes: 99961593e364 ("s390/uvdevice: Add Retrieve Secret IOCTL")
Cc: <stable@vger.kernel.org> # 6.13+
Signed-off-by: Timo Keller <tkeller@linux.ibm.com>
---
 drivers/s390/char/uvdevice.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/s390/char/uvdevice.c b/drivers/s390/char/uvdevice.c
index 4d274a2ee84d..f1ff4d6c07f2 100644
--- a/drivers/s390/char/uvdevice.c
+++ b/drivers/s390/char/uvdevice.c
@@ -40,7 +40,7 @@ static const u32 ioctl_nr_to_uvc_bit[] __initconst = {
 	[UVIO_IOCTL_ADD_SECRET_NR] = BIT_UVC_CMD_ADD_SECRET,
 	[UVIO_IOCTL_LIST_SECRETS_NR] = BIT_UVC_CMD_LIST_SECRETS,
 	[UVIO_IOCTL_LOCK_SECRETS_NR] = BIT_UVC_CMD_LOCK_SECRETS,
-	[UVIO_IOCTL_RETR_SECRET_NR] = BIT_UVC_CMD_RETR_ATTEST,
+	[UVIO_IOCTL_RETR_SECRET_NR] = BIT_UVC_CMD_RETR_SECRET,
 };
 
 static_assert(ARRAY_SIZE(ioctl_nr_to_uvc_bit) == UVIO_IOCTL_NUM_IOCTLS);

-- 
2.56.1

