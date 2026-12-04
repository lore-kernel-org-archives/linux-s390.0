Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381277;
	b=vKatQxwWhfEFDopYQdToqGJ7TWG6h94RyKKFGMqYyN6xMn6sqpaV5egAs35HTDPZJOXH
	 GHAmDDMC7LUsl5lDfrTSmzWG1SwcTA878V7J4dzx9hSKEF54BnskeSlolUFwTLPfs/O2f
	 v8rjnb3PlYSL06KgxiemVHjAZVNDNUcZvqLsz27TDr8gHRLeBi13vzVcpUnP4/uJu/MWt
	 KbJJ+OeTxb6XmUCSQiPouA6Qc+eiSGhTVJy5IvBJjAjqagyMnKrGnJ+c6hbvlA0dlYDzY
	 1ZunX/nroZZ3T2RFh2/8rIdR/SjiHbCZplHQ7s3YLGipqoYO7i+j5KTJbwDer8egNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=qqMQCszeOfkWPKi78pyniFZ65t+nZ7WZJGxs0Vm7QeI=;
	b=Q/gy3fwNXeWKfpqPwekjGYWLVbn5W54UfkuVepl5wbWW3hOtVBcJF0RYzRMWHsPEJw0M
	 mEZnsmbO9dDb6wMyxZFklXfGt8xYZkPv7RB9i3qpGVdSnuTqTP3td7f8axNcmEQBegavR
	 0BVN+XtzFbHZwp4mSFpoFqfkt5WX8UU/cogRO/EQx5+MUOnGdEg7CResC8J82M0fqTleG
	 +t2UAS2cu11lsBwBhH8OfAvBPVdeF0bzVb42uIYiMf9FwgtxuuJtXoM8oA5a69qGoC3yl
	 DGyW89d5av1g8eusfX/zRIkWHdDYMaDBLk/MIpvSGVienMRPAeToQufp3N6tjQuDXsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GvwOIm64;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E6F606A687
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 10:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E6F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GvwOIm64
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a9be758734so677833f8f.1
        for <linux-s390@vger.kernel.org>; Fri, 04 Dec 2026 02:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381276; x=1796986076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qqMQCszeOfkWPKi78pyniFZ65t+nZ7WZJGxs0Vm7QeI=;
        b=GvwOIm64W9XX+72CCEmJ7ynE1qkorm4PlE63+YdETGypdFFVe9CS+M0Sq9in5jhkdG
         +qr39yCdsa+8Yle1iJjQZSo7a54RE4Iflzxdwlrj99jdvSyVkf4O8MvI59C1Z//5My57
         YUacp/EQAP9SBAFhMjJse6QwdLbzC+4xu0UhTwhDUUNKJ1ThmjHc962aQMrf16N1Riqx
         Zx+Pxdkw0CkdPQiDAwMTQDcZ4s6zMRCisGrybedxiQg67++GzyJ2sXtgfV912q7G3RtF
         2FLg06LkJWMxOXs0kEp9nJ4Jsg399bfAE3xiarNTLYM2AXvMc50LzDzssV5yTZ6PHovm
         vvfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381276; x=1796986076;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qqMQCszeOfkWPKi78pyniFZ65t+nZ7WZJGxs0Vm7QeI=;
        b=dlYg6Epgv9A7eOyt5ugLoN61DnZY9HqOHUl+T/NIdxnDmqFd7bTiJtlfytQoB2/eNM
         R82i4XIwva/UddQmFYbCriZfQUTqdCo+Gpd+n2sHUHcrBMwMD+6AJBKNCC0qeDSZVPep
         SlOlrvrU3wjjhuITgaN7s7kU+BFWqG0gHYNlO6PoQFO14ViY9JqOPAkSHobOq0G5BA6k
         Kjh+hn+FeVSng4GkUpZfG/fTW+4d1ATuVQ+yCsKw4hNm3T4LnvVhuzQ/qWJE4NI5+bXV
         AUgGlLm7DFQ5bXcLE9kklX/UZDS3dmtvC7NyE6pEXdupyxFGGNVuNaNCm6SRGLd2XgTW
         9arA==
X-Forwarded-Encrypted: i=1; AL+hErGJ2AQkAFR0pQH4Xa0yiD1vu5ngDy9yg25ksAVS+/E5rcKKa7J3nQwqqKrSXC+EZKzdagA6qmJSOHnh@vger.kernel.org
X-Gm-Message-State: APuU4Z8hpoCGQorsFeq/LyjVLdG+uGbTZgHagk548vbQ1Qnzdxy6gEqw
	QV7HEMREiWiFYV4M1zsp4U4p77e4u5i6v+/5tdiS6uNQq/BVtfEUM5eTbPc/GEj3mM0=
X-Gm-Gg: AZFdTZdpG3toP2AAMajBn7Ujvy2+AXyGLW6nqsrEhW74GsbD4aRcqK3+SPzxcKjaLNj
	4z0f9RcXYNpgJNMrVcJPJtwPsCCQuMGyPiJsLVy/wVwdVhRARUAkJI0m1yQ9DcsRNpCUMIiNjXW
	rZ4PkX67s7f8kBRdIUk/auuwtLLKRgpcGax6vLxOCUp26akpNkbKWolGMs2dp7paYFAt+R9+aPU
	LgaRFzaabYoozEtkjkPkJI2owC3zUaLX2EOY+V24U9uvUqt0gdiLjtArqltDrayIJthDHz9BnKY
	J+2KsCiZiHOMeYTwwZ7kfcT7IYGwZ28zOkvnNL2rfULXw1NIqb51h1B77qUpNgN0auDTJaSnY/X
	GlMgpgjYS9EBnOPmKels1al0hf2MjdcAzZ4240Fd1D0BYmdSFHKniFVHfzgB7/p2gYYaIm3fOJ8
	Y8VYLIQwi5TpMKudJU+E6dUxbKhVe9iAThxWk0A16kZqJqLSySLyS21lp7xc9Y2svRtOVytdjda
	tzp87EplFkwhH3b0fokwZkqMt+OvV0tQ1vqwdL3pefI4MbJL9JJPsVFYVTdTOyoEw7M2x8hFd04
	h/0eE8xExSyOdilWj0A80YqJYBT5qliw0Vv5Lum6FJzBRWFxIL0VthiGRdisrmJW4FLlAxTfu7l
	0CbqiapOYwW8LQ1yN
X-Received: by 2002:a05:6000:2083:b0:4a7:557:f96 with SMTP id ffacd0b85a97d-4d1e974df9dmr3141523f8f.21.1796381275968;
        Fri, 04 Dec 2026 02:47:55 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d173ab8e3fsm4891524f8f.42.2026.12.04.02.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:47:55 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alex Williamson <alex@shazbot.org>,
	Eric Farman <farman@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Halil Pasic <pasic@linux.ibm.com>,
	Vineeth Vijayan <vneethv@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Tony Krowiak <akrowiak@linux.ibm.com>,
	Jason Herne <jjherne@linux.ibm.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org
Subject: [PATCH v3 04/11] s390/vfio: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:22 +0100
Message-ID:  <f6fb038f12e6177b2442814738995ac83a9e7fc5.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1781; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=R0EdrKeVOFH2gmF3l3/XwEITKEmFoaCdfiLQ5/MivCg=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppAS9VouxjKaXKnkkS97l7FH6ZlHkoxO7h+4 Zgy7efkNRSJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaQAAKCRCPgPtYfRL+ ToXyB/9Lt+Lg+M6h2+wIvAuM42A3lMPp3fIu56hhXtgM7n5KYoZ2naEVXzvFbt4yCxBKVAQrlFA NFeGAVD9cZAwqVjBws/325q1aRZwCUauObcRdhAWfgYyza1a5weVYh8Z8SfxInCl1axDJ968h+0 Pb49Ul4TWTaM1EALyT9Q1ZWWZ1Um3467v8ANtfOglPJINjarZgv7lB1bPIrdFeCh+ngEPYWPKZt 2/a4pzS0DDVfNSPCycS1XWinEk1LlOD+7ZEgi00EvhW0/ud90nfDhEN9f/Cd//o5v/NYEvteakP UVIRFp+ITBesNcvm6C+I33tibERUi8QeV4JeY6ywt2pXIPbd
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

From: Alex Williamson <alex@shazbot.org>

The vfio_ap and vfio_ccw drivers bind devices through driver_override.
With the introduction of the support_driver_override flag in the core
driver struct, it's now required for drivers to declare themselves as
driver_override compatible, otherwise driver_override bindings will be
denied or generate a kernel taint.

Set the support_driver_override flag on the vfio_ap and vfio_ccw driver
structs.

Signed-off-by: Alex Williamson <alex@shazbot.org>
Acked-by: Harald Freudenberger <freude@linux.ibm.com>
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Peter Oberparleiter <oberpar@linux.ibm.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/s390/cio/vfio_ccw_drv.c   | 1 +
 drivers/s390/crypto/vfio_ap_drv.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/s390/cio/vfio_ccw_drv.c b/drivers/s390/cio/vfio_ccw_drv.c
index 7546bd137e4e..77765cde87f7 100644
--- a/drivers/s390/cio/vfio_ccw_drv.c
+++ b/drivers/s390/cio/vfio_ccw_drv.c
@@ -375,6 +375,7 @@ static struct css_driver vfio_ccw_sch_driver = {
 	.drv = {
 		.name = "vfio_ccw",
 		.owner = THIS_MODULE,
+		.support_driver_override = true,
 	},
 	.subchannel_type = vfio_ccw_sch_ids,
 	.irq = vfio_ccw_sch_irq,
diff --git a/drivers/s390/crypto/vfio_ap_drv.c b/drivers/s390/crypto/vfio_ap_drv.c
index 8e69ed286bb9..2d47dc643269 100644
--- a/drivers/s390/crypto/vfio_ap_drv.c
+++ b/drivers/s390/crypto/vfio_ap_drv.c
@@ -62,6 +62,7 @@ static struct ap_driver vfio_ap_drv = {
 	.on_config_changed = vfio_ap_on_cfg_changed,
 	.on_scan_complete = vfio_ap_on_scan_complete,
 	.ids = ap_queue_ids,
+	.driver.support_driver_override = true,
 };
 
 static void vfio_ap_matrix_dev_release(struct device *dev)
-- 
2.47.3

