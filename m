Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314383;
	b=IO0W6cD41ruU5FzXvhaCn3FsD1cEmbYrOLR8EEcpkIWWUnidpQqIr22AQe2LUj4LpMJT
	 Op1JV/WEQOu/LlKtT5dB8Cj6hYoY6FN4J2Ju5MdgxA8gA4pWwc4DxdTVuUpMJusAi/arg
	 0e7WAbKKVVvod5lSIZbNQnx9LmsjpLTAjE1TiLrfAQgLu4zYCqFf1i9UEYxWH0SmzX903
	 tAathIVztS1Dt5gGS2h+987oTelcsUcoI/6NSzSm9/GkbEHKIZS3KxIxbzQpzflcHQx/y
	 m3vLLId/1Pr6SQbncOnLuw0YGqyW3fCGSneduYHdz7tYyVtPTLuW+7occRMHDs/m8Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314383;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ILMSbs4L/QEXxXr01E2e+aHfJzQEBSdHxtDHhks5r/U=;
	b=wycsDx+m3bxBvvfgLp0/WfOybkY0PQjDzoCLBL9h8FocyT1xR0a1bGMjHOljbEfKatOR
	 BsRspY2NyBfTjj1m5xnwcQY0qdi+fdVyizq7ZTsD+Rzql7i/RIXDCakA1RoGDBXbPMLEt
	 CuMu+kmeC4dDJiS/bNsZ8fqV7zkbTlP2Ko8Zvs89eoOJP1CtFq1se3KKpq5abNY+NsBQd
	 cEyZfsACQVmtWH3kHzXrAISRt6SYF+11DETt2XU1HvqVXXif0RdH0eaub+hKk5HPOdXty
	 6oLgEAByaZ1Ubjvhy1L2QVFk3s2NS9TRVaaEjHB02ZGYvJjgg67abF2XGcjCWAvCYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Lmnzd+3g;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F1E606A322;
	Thu,  3 Dec 2026 16:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F1E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Lmnzd+3g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=IL
	MSbs4L/QEXxXr01E2e+aHfJzQEBSdHxtDHhks5r/U=; b=Lmnzd+3gXmcWF5aO+6
	YwyrfDpXsWNEiP9Xki2Zqz9JZ3dvbXxUWbAarqqdBo1EXZacbu62+X2buLIGCfu1
	+McOppqyU7KnNDQH8pbZa+mE6EiN5hsp+5tj3SnmlYcN7BTVpmTV7Ob0q3laa7En
	lY5sdLBJKue/a7lwUWOpP6Ijg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAXIYf2lBFrAVXpJg--.54494S2;
	Fri, 04 Dec 2026 00:12:40 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: akrowiak@linux.ibm.com,
	pasic@linux.ibm.com,
	jjherne@linux.ibm.com,
	freude@linux.ibm.com,
	dengler@linux.ibm.com,
	hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com,
	svens@linux.ibm.com,
	mjrosato@linux.ibm.com
Cc: linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] s390/vfio-ap: Unregister the debug area on init failure
Date: Fri,  4 Dec 2026 00:12:37 +0800
Message-Id: <20261203161237.1025099-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgAXIYf2lBFrAVXpJg--.54494S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw15KFW5trW3CrykCFy3urg_yoW8Aw1kpa
	n3GFWYk340qan3Wr45AFW7JF98AF4kW3yI93yxCw1Fvr4xAry0y3yYyay8AFW5JrWkCF12
	vrs5JFy5uF15AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piUPEDUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RiC8GsRlPgsVgAA3r

vfio_ap_dbf_info_init() registers a debug area via debug_register().
However, vfio_ap_init() does not unregister it if any subsequent
initialization step fails, leaving the debug area registered.

Fix this by calling debug_unregister() after unwinding the resources
acquired during initialization.

Fixes: a084c44eaa6a ("s390-vfio-ap: introduces s390 kernel debug feature for vfio_ap device driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/s390/crypto/vfio_ap_drv.c | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/drivers/s390/crypto/vfio_ap_drv.c b/drivers/s390/crypto/vfio_ap_drv.c
index 8e69ed286bb9..9236c77e6a4c 100644
--- a/drivers/s390/crypto/vfio_ap_drv.c
+++ b/drivers/s390/crypto/vfio_ap_drv.c
@@ -173,28 +173,32 @@ static int __init vfio_ap_init(void)
 		return ret;
 
 	/* If there are no AP instructions, there is nothing to pass through. */
-	if (!ap_instructions_available())
-		return -ENODEV;
+	if (!ap_instructions_available()) {
+		ret = -ENODEV;
+		goto err_debug;
+	}
 
 	ret = vfio_ap_matrix_dev_create();
 	if (ret)
-		return ret;
+		goto err_debug;
 
 	ret = ap_driver_register(&vfio_ap_drv, THIS_MODULE, VFIO_AP_DRV_NAME);
-	if (ret) {
-		vfio_ap_matrix_dev_destroy();
-		return ret;
-	}
+	if (ret)
+		goto err_matrix;
 
 	ret = vfio_ap_mdev_register();
-	if (ret) {
-		ap_driver_unregister(&vfio_ap_drv);
-		vfio_ap_matrix_dev_destroy();
-
-		return ret;
-	}
+	if (ret)
+		goto err_ap_driver;
 
 	return 0;
+
+err_ap_driver:
+	ap_driver_unregister(&vfio_ap_drv);
+err_matrix:
+	vfio_ap_matrix_dev_destroy();
+err_debug:
+	debug_unregister(vfio_ap_dbf_info);
+	return ret;
 }
 
 static void __exit vfio_ap_exit(void)
-- 
2.25.1

