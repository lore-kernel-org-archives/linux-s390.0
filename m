Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348433;
	b=XUAqosXNKVyMK49MLuZmmEjN2COQqIjtrFcLh1J9Hq46DPQU6FL+2yZr/1l95AaNhb9e
	 /MhyVqZSGDxKwx23uq/l/LFb9rzETuCIsWbIuH2vkJ5FTf/DhhFOFE/2yTmssk3PhLD9M
	 sBvqnk+e5aPphJY/8mcoVFR752aQjXhfBgg+MTbUAXhNOK78yeEe/Yqt2Q9nLUZ3Fo9hi
	 btV6WH+gc3Khu5e7zFydt+wAHOauwEZAOKk1UHHOWa/7n8dzHcYlSaUHkbjlCgROuirpe
	 EqzqiC1+Qot0fyglzdLbeRGNj+Xo5z9zOZOr5qO+YDegRVVew6c63BbDTB4Db7tyVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7NZ/H6ZpEejAsqNQBvRyIr7W4k1jrPvR4SbKitZTNQc=;
	b=LjqtR9Ub7W4cCQrxbZT2E6GQk2zbp9w0iwlZ1H018aXt766tL6AK9mHueGtk2DuspU9W
	 bO3eGPIL/Dc01ghzttCrQTxyWrYhjcP1M75BSlJChLyMJuXCBdHXj8cCYWdjm2pqad9+J
	 4hA1YyLfILgesdf7leHuYR8lOd0Yo2WRhd8PrGlM6XttFq5llKkjS5IzCkmlHRXvjb+f6
	 VvplhXfFIoKb3T6yhHnM/fI2zbNbfEj/UYBZ7KyGup8R3cyvSM9q4B1SIbKIWw4DtJwA5
	 7cPUHQXzCtKTwLpja+HVEICkedeFSukSgVXpa8annlIv1wtqsUIGTnxJkm+8VJnFhwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="h2l/4kSC";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBFC606A681;
	Tue, 15 Dec 2026 15:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBFC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h2l/4kSC
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0P1e665065;
	Tue, 15 Dec 2026 15:27:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=7NZ/H6ZpEejAsqNQB
	vRyIr7W4k1jrPvR4SbKitZTNQc=; b=h2l/4kSC6lvDOyQt5YQdUNqfj9JETBNTH
	W2VNO7Aaq3ZqSyopDApOu7E3MDz0qBP++ThBr2azAFiSurmWTSr2urqxnLgHahYt
	c6f3hVJEKGLethx/InIQSfJpMFa5Cpcf/RA8hGnGvTA6pUIQ5DE/w2pPUROdL6be
	rIT6dS8UYIZwAa2Gw0GxH1op1AgryU+3IkOikMrMIuOS7YZJ99jXxKT040k2wUT8
	YCpy0A3qOeDIyFI8JAeGsrf/OzuHQoY9HkxP6Bz3sg9PjAieDmoWoyPoh/GGvVZF
	9NSD2x/l0PQnypA4vByKwZ3PWS14WYWXDK4tzZq+GWX7gJNRHDIWA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmfhyk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:09 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4I8A3958429;
	Tue, 15 Dec 2026 15:27:08 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k314db-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:27:08 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFFR69R24052302
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 15:27:07 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F1E558045;
	Tue, 15 Dec 2026 15:27:06 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 759E158050;
	Tue, 15 Dec 2026 15:27:05 +0000 (GMT)
Received: from li-7897874c-2179-11b2-a85c-c322b68a81ac.ibm.com (unknown [9.87.128.15])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 15:27:05 +0000 (GMT)
From: Janosch Frank <frankja@linux.ibm.com>
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        borntraeger@linux.ibm.com, cohuck@redhat.com,
        linux-s390@vger.kernel.org, imbrenda@linux.ibm.com
Subject: [GIT PULL 08/10] KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails
Date: Tue, 15 Dec 2026 16:21:47 +0100
Message-ID: <20261215152630.555303-9-frankja@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152630.555303-1-frankja@linux.ibm.com>
References: <20261215152630.555303-1-frankja@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b215c4d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=Y-w8PQXEj7W5pIDz7D8A:9
X-Proofpoint-ORIG-GUID: Dl_4QuZUKolDNVpWVIji6PKngccFRcoK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX3lOHFsFK5PwD
 mjQqL4jT1YmghVHLzCy2F05D3mDyEYUKWQ55DZKpjNGnGNlJ3rvaR/9TukZFU309OMykzBKF/PL
 nMWVWVedfaSNcWzRngRIRMutjgets2Q=
X-Proofpoint-GUID: Dl_4QuZUKolDNVpWVIji6PKngccFRcoK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXyy1VDtqeY4nA
 c2xoa6py4E0JaYdkNJ2AfJOwXODudm+2x846mmbdmDafLpFFqKh0z6ocCUZJ1uA57W7EoLvujbv
 9Wna2ODo14Zb1CJBTJYkokGTubNJO7xDMazCBeEsVEGGwLuxKTQU7lN5GtG43Ocfnf2W0DEfgR+
 6C2A7dopBNIv7PxuZeW/bwrEQROH75Vg6wLHqj1MIWN/WfJ/yRHFpilttKNiozC59FT7tbqjiyj
 DzeNI5S5kH5dHzOAgS51y7PTsOsZdw8RNtI3a6/YyuHj4Cfmc4+xMQNwlSVPOw+hX9GsQwipdST
 1tblJ7mr7WwidYhLbdAJ4ds9mPVVhDtFYHVjTwyr+zqeO2g5PTBvCcOwIRi1/1GiW2mzxN/Ek/z
 nN4qGK537f4olmdvfKL29WzNAQI/nWEbDbS0xmRlSrOP1YuIkv+DWwZMivzmqAme3eA6QYQk05b
 g4GeBKkn/yXbjby/AZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

If kvm_s390_fixup_prefix() fails with a PIC code (positive value), do
not leak it to userspace. Instead, return -EFAULT.

This will probably kill the guest, but it's the only reasonable thing
to do if the prefix cannot be mapped, since the CPU can't run anymore.

Such an error is only possible if userspace does unwise things with its
memory mappings and/or memslots.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
---
 arch/s390/kvm/s390/s390.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index e9ddaed915d6..264db39ad271 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4356,7 +4356,7 @@ static int kvm_s390_handle_requests(struct kvm_vcpu *vcpu)
 		rc = kvm_s390_fixup_prefix(vcpu);
 		if (rc) {
 			kvm_make_request(KVM_REQ_REFRESH_GUEST_PREFIX, vcpu);
-			return rc;
+			return rc > 0 ? -EFAULT : rc;
 		}
 		goto retry;
 	}
-- 
2.56.1

