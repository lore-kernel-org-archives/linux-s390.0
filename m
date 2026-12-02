Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237450;
	b=ZLlSs5yxIQxXDQY2Cvn7cQPdth5YuiBMWfE3F0u+ieM5/klC/qOC5liqUk4Wdqz5nDc7
	 0yxSvI4VcYfkWWECAluam2V2kliolFayJwvPA/rZ3nG1YRY12rQBSyTH+Rz3F2UOl8oSH
	 lURF3pGGy+XgH62pWGZafDVd56Lc7M2wHMnfVU46u45NnTtO4lkVgPoSmTDZXKqkwoT67
	 k4XBV3HulpqjycbZdojl4IYTC770sX+QcB99FqeCBwzFRyXWD14l7WWZvBEgFFEcmcVF5
	 57WxOIyM6/NEo7nnOHa7MlWGnTm88GrVyIP/U2PqZrGOFQz5MV5jnJ8D3rYHSf6IY2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YefVFiBo6bSDL5hgEf8+QSCx5y+Xce7vbMQPnBajlUY=;
	b=ZhPv0TVwngNBsq8YXdNHj+lJATp76B9TbQSXxNPy7BfbO7WCipuzbnUEuKEllgyykPob
	 C3/i8bvSemF514F8DtUMd6sIkv28l+kJGCbfj3hZVfiXICSow3Uk8wTYjuJ9ynZVw793k
	 szgDls7JzfsBUzR1uNzzfJ99Q90r4V2MOeltNGnBglNDYVls0bOq/4hIVkNsVaM665TzR
	 JRA+z29gXK6X6i0TgED8yTVRMZ+tW2EQDGH12kq0jNjClzxOFGDapP2fcF5+iKf6b4WHW
	 5yooCh9Na4H1TnnvQWw9Z4A3LcdRncxDv8TDv5P2RO71hPVRUePQFKTf8Km8xNR4Rgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=P2slMxPV;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C356606A69B;
	Wed,  2 Dec 2026 18:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C356606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=P2slMxPV
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I4w931156911;
	Wed, 2 Dec 2026 18:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=YefVFiBo6bSDL5hgE
	f8+QSCx5y+Xce7vbMQPnBajlUY=; b=P2slMxPVZEvKSgx4j/hL3HP0wASn6/zBi
	n+SLYr9C7aDrHx9QcYk8KyDHSlbl2/xRIAKPyA8vYF2wKZLC0L5Yx7jZjTLGT0H0
	TqDDinya4pI0QwydZ79j7B4Y+2DO08f3idKy7emN1Ked1j9yAw+0P6OjILDf06X4
	iVl8d2jfQL1KWxoEpxuaBwjBoG//nXqwNnbPQ26+/kfr+ohYZ+Ofwu6mJ+QqqkLf
	VvVr/xIHj59RCWM5b/WK6Vc9LVXpF+ufuXv30vQBqtclkGTCrkxVNS5S5U3cBHLz
	ocfHANxldrVoGSn2DK5IYHv8+1Z2LPPB2qBcOSsI3I/sg07frKmmg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7us5xm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:25 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I7Q0A2796965;
	Wed, 2 Dec 2026 18:50:25 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsb3dx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:50:25 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2IoLR446006634
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 18:50:21 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 64ACC20040;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 42A3B2004B;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
Received: from p-imbrenda.ehn-de.ibm.com (unknown [9.68.31.243])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 18:50:21 +0000 (GMT)
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, frankja@linux.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, schlameuss@linux.ibm.com,
        gra@linux.ibm.com, seiden@linux.ibm.com
Subject: [PATCH v2 01/12] KVM: s390: ucontrol: Do not mask -ENOMEM when translating
Date: Wed,  2 Dec 2026 19:50:09 +0100
Message-ID: <20261202185020.241132-2-imbrenda@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202185020.241132-1-imbrenda@linux.ibm.com>
References: <20261202185020.241132-1-imbrenda@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b106871 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0Yj4GNeYBWgtlkHHeR8A:9
X-Proofpoint-GUID: kezwNH9eEIp7HxjUlJIekHbawekSzZL-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX/u4en42S0qki
 b41zVswJshRWezIKNYqyWuIrU3gH9PUs2lpEbSmrKOwA6aREe4AumCISBryYPqJvq7eMpOLksC2
 WapASXk4riBJ4puZlLMw3AIuYySPllY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfXxB/BamzCfGh4
 cV9trww17FLN3g/SzlVEauBkv+2daaLYgb/KCWlzln4YjjHBCwJHwihcVIZ+bkoe0jIHctaTpff
 hrpSRe6vnSYI5pfAmA3WwD+3GR0AacfXgzfiz64uZrFhVe0DF6GeZ/bCI+Esnsp3H0Fb2a2LM0f
 4+C+jT28YcVC3hMgVRFYysc+swYlindWaWsy6J/PvprZEifokbiHkVvmIpLhMh07ZKnEOqttehO
 T5cAyxi7YvYJhcF1MGmaD+e8TkvTvlf4vSXr/f1T237BJqcCjN9nlcDAwaBxR9SbDaOEeb1o6H3
 /J5xxpWwX2SZOYbCaMl67zh7NIHZksGu5DvgHG5Z3Yn+wOr0yXXox06Gi/mUKVXXxIWx2cpWlGC
 dARsiVe+n6BdTY14YYzWhr/WkfnJuz1SbhxG0Sn9cBaIZJGSQGzE7gvQKbazKCFZCdj+fuw7Oz0
 7PPPGVqVwV52MR4R5zg==
X-Proofpoint-ORIG-GUID: kezwNH9eEIp7HxjUlJIekHbawekSzZL-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

Do not mask -ENOMEM or any other error when vcpu_ucontrol_translate()
is called. In case of failure, return the error without masking it to
-EREMOTE.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
---
 arch/s390/kvm/gmap/gmap.c |  5 ++++-
 arch/s390/kvm/s390/s390.c | 10 ++++++----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index b9d92bef5459..ef1243ad4e54 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -937,7 +937,10 @@ static int gmap_ucas_translate_simple(struct gmap *gmap, gpa_t *gaddr, union crs
  * This allows ucontrol VMs to use the normal fault resolution path, like
  * normal VMs.
  *
- * Return: %0 in case of success, otherwise %-EREMOTE.
+ * Return:
+ * * %0 in case of success,
+ * * %-ENOMEM if running out of memory,
+ * * otherwise %-EREMOTE.
  */
 int gmap_ucas_translate(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, gpa_t *gaddr)
 {
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 9900a1a1c148..4ef7ca960b46 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4309,8 +4309,9 @@ static int kvm_s390_fixup_prefix(struct kvm_vcpu *vcpu)
 	gfn_t gfn;
 	int rc;
 
-	if (vcpu_ucontrol_translate(vcpu, &gaddr))
-		return -EREMOTE;
+	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
+	if (rc)
+		return rc;
 	gfn = gpa_to_gfn(gaddr);
 
 	rc = kvm_s390_faultin_gfn_simple(vcpu, NULL, gfn, true);
@@ -4612,8 +4613,9 @@ static int vcpu_dat_fault_handler(struct kvm_vcpu *vcpu, gpa_t gaddr, bool wr)
 	};
 	int rc;
 
-	if (vcpu_ucontrol_translate(vcpu, &gaddr))
-		return -EREMOTE;
+	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
+	if (rc)
+		return rc;
 	f.gfn = gpa_to_gfn(gaddr);
 
 	rc = kvm_s390_faultin_gfn(vcpu, NULL, &f);
-- 
2.56.1

