Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381279;
	b=CwVVXjhp3ig2FOVMoeXy1x8sOPYgeEN+W49csD5fiRde6m77cCyIpXiTx+v9tDgQsSJU
	 3UM029sWUN84zf27RImgi0gf+WhKs8JXwE9yEPjra9qgby75ybB141zUVn00aJMTkQfUL
	 W2wtk3QZjb5Df5265N+Ku3scyq+A+nasDJKm2tRXhwr7Q1tsH9Q/NKMVVvGS56KX3qt61
	 Nxi7RX5tYUnW5PNQwYVtOT12lcL0Jqjrn77XRNOUwLRYJQ2i0+y9ullh+0RtQW1tNqSn7
	 aeuxSggra8ZmdUJEn0pMmTY22k+zYQFbBbnrlIxgwx1CvRhhxPYkBavjL3ScEjsHmEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=IKNnHWMLDNxJ1nvg2uHHEWoK9mM4Jp01+31pF4btJYg=;
	b=Ro2JSZjK0gPS4ZOIKbZPAK0nGRJSpWrYOPRuyyXb2o/8Ha1U54ZCyOfTiVOlQp7MInIY
	 RC66rDjDuLmWfVpr4iYAcuzGsaLaAYfLLRBw4lGZkOxDUyk2UY4SJvPD6l+ZIXZN57MSl
	 DXwqrVZXFnxtQQJUDISZF57SWw/aRgi0Ky9QWu6A+8d6VQsq8Dmi9xv162v0D6ycEfv/x
	 5ufdCdcUgziylJ9Q4CMX67O1fqt3VX3hhUT0+80gHTlkrKKgy3ZM/dmGNKHMgaebccMZV
	 hMoUqvk+MFnrqYAEjZg0yqEfVvEuNCOq8NlMrHUqdVVZvpkMvdzED+/RnV+I4uJfedQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nEBRLAqi;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF827606A334
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 10:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF827606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nEBRLAqi
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a358881793so348272f8f.0
        for <linux-s390@vger.kernel.org>; Fri, 04 Dec 2026 02:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381277; x=1796986077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKNnHWMLDNxJ1nvg2uHHEWoK9mM4Jp01+31pF4btJYg=;
        b=nEBRLAqiCFWWHoDdiW6nSg4tiwU5LclrrpDVITfoeerjz0ibTKy9h5Y5fM5xTI24ii
         Plg6wUQMBevDHk+TD8vyKwiro8t/4yezQKb2wEuCe3e/5y/CUPeNQAsdEj4uA+aM+aFJ
         PwmZPJM+21KvvX7RMYw/tKYF9pvsTNFqAHzQx/ej/rCOj51oJiy6zzfSh6AAnpD4LwGP
         +be6wZikT1B0zGoVcskghTZ6T83RoSMw512AN7JVPLuzE6gokFjP4paoq//eXSPMlzkP
         6rFiT/A2a1/I2jvAfY9Od4dLpXVaRc69fJCH18WFZrzUvWuGpagJVdm+grli9RE3P9AL
         KYbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381277; x=1796986077;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKNnHWMLDNxJ1nvg2uHHEWoK9mM4Jp01+31pF4btJYg=;
        b=he9c3FQrdL5PCiZJbq8Bk/hTf6mYs1/pxYh7u3SV92tusaZsDeGfKAKHHwBMS4A2dt
         vRk0yJ9/frGysytHHyV+rntq5ttQNWARmiSE+Tm8OAAPIgM3OVm5OYREOSRwVoF5k0R5
         3cj9MglVtHbZ+/RIWzCX7sRk0hrAca4VWgn4jzNSXwcw+KynpBbSdtDS8qct8RHg3lHr
         aqQWBFMr6n2Gc/bFeKO7RlpOQkbmGKwILl8pdJKOnqcFSMXHlYiKCGMEdlPpbS+/swin
         oX4Hwz5pL/dP2LJe1+Rd5ku2VOFKU7+6x6ocZm6VijravF31opcKmfIuLwyt1lmIdsOg
         oRBw==
X-Forwarded-Encrypted: i=1; AL+hErFeBYQkWzFOUNs0l/So4G5AskszPF/75oXGA6SuErkGXbhL7ocDBTkn102bLIO9uNhhCi0ilurX3sKx@vger.kernel.org
X-Gm-Message-State: APuU4Z/o0kzErH47zYcNJJS0G07xhtIo2YtyolROFNCb0I5IyHW8pb7+
	MoIR2ZofP6tF1Iz/RHoPrbfMjXxzzwaubGo2O3zwjqP+HNX94V9IoyHn49mm+a6MxoY=
X-Gm-Gg: AZFdTZfyN/Hmhlm4+3iEA/y1IsV8/nXwuvNCXuitYt8HxsEUT/zrC9Y0e3OPK9xXlis
	9gfGXXG3aSmJQLFnKn0UD2O0g4zLyIIFXYPhgdV4GqIaD3adyFzw3zWIe4t20FBnXsjkcZw2ALE
	MuclAOPPvZXIza9J0eRz7FtvpZj/8f/SL9f1g92Kmp+k3mBZrLAXJJx/88m7ODcqr302Yzy6m1Q
	wXJb9vvJtkmKP53TOzWjiqzd6ZQ9W+zIJw1bHXqitHS0jPIRP4IethySNQCyjwAKjewF671wTH5
	936FQn8MkdKAwcX7KAuLDaPmokL1BW+j1BTLlAFvYd9oDvtGfWHmp/o+8lJwrneQPLcFj2fSF2x
	XuiK2oQu6zASnI3R9rSds2JdP/zL92BPthTjA+rzXHSu4IAmJvlaaRRiK26My8yAJCzytJUyRLB
	6cXT90jyT4iUh5rPPi88ZdWL7ve++fxl5Q6rsyohQFlzN4bA+l6nXQUFOTbGzG6QIYuJ90sBagb
	L5UnVlN2DEoX5prnXIHC8u3dJSAGrpwVvmHblqVoXvhE1XvnCcPQXNzPncPzoIkPnALHi9T7Rnd
	KVPVYBRGXd86CLZOh8BMA6/r3+Px7WVcsMitP1SQwgMuULj+gSGkJvIqPoCW0381Xxo83jtnRpS
	yss8OBPZ5nNjU1LLuyw==
X-Received: by 2002:adf:e014:0:20b0:4a7:790c:4a34 with SMTP id ffacd0b85a97d-4d1e8dbcf78mr2296833f8f.20.1796381277415;
        Fri, 04 Dec 2026 02:47:57 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d173e9514csm4465973f8f.43.2026.12.04.02.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:47:57 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Peter Oberparleiter <oberpar@linux.ibm.com>,
	Vineeth Vijayan <vneethv@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	linux-s390@vger.kernel.org
Subject: [PATCH v3 05/11] s390/cio: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:23 +0100
Message-ID:  <582773e9d136efed89479fbe1d3833ef013f31ac.1796376468.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1377; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=dvWD5WhAbJJGJqblIPA8lPaL37nzhGtmJt1jiiE8L1g=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppCLfumBUuybjOnLZrO1rCqveyCZHSCGzJk6 oK56KQpZ8+JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaQgAKCRCPgPtYfRL+ TonkCACj8KYdNPH3Oqqv/DfXbsieW2wm7LHTeaJB8hiqEW2fzS38Iz23/+0a3QUaudwBlsLA0qY IeRPvI1V8YfBvBJMNnXz8EHF7+ZMNTqn+fT7mnhCc3uJ/eQeYRQx/j7DKGNRFwd6jzaGE6XXwm1 VCl4I3egXIXIf7j8Jte075WsC6w78wDrzE9nNPaKe5RVKqozuEMjv10nl7vGv2QZMMCwsoa/vc5 WLCUXZ+82z9qCdBVgK2HPxKbVqsR3/w6YiwuETZvsobGNf4Lxioe/P70BIRJC9hfl3b1uN1/hC3 ETvMaSdtNtPMNrRUhkYxni5sNU9oc9tet9ZC9fCSw5btxlYK
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

From: Peter Oberparleiter <oberpar@linux.ibm.com>

I/O subchannel devices on the CSS bus can be bound to either of two
drivers:

  1. io_subchannel: the default driver
  2. vfio_ccw: used for KVM guest pass-through

Although the CSS bus also hosts devices that are not I/O subchannels,
css_bus_match() ensures that only compatible drivers can be bound, even
when driver_override is used.

A previous change marked vfio_ccw as compatible with driver_override as
part of the logic that disables driver_override by default. This created
an asymmetry between vfio_ccw and io_subchannel: users can switch a
subchannel device from io_subchannel to vfio_ccw, but not back to
io_subchannel.

Restore symmetry by marking io_subchannel as compatible with
driver_override as well.

Signed-off-by: Peter Oberparleiter <oberpar@linux.ibm.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/s390/cio/device.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/s390/cio/device.c b/drivers/s390/cio/device.c
index 68dd4a62975d..bfb0a18c395a 100644
--- a/drivers/s390/cio/device.c
+++ b/drivers/s390/cio/device.c
@@ -164,6 +164,7 @@ static struct css_driver io_subchannel_driver = {
 	.drv = {
 		.owner = THIS_MODULE,
 		.name = "io_subchannel",
+		.support_driver_override = true,
 	},
 	.subchannel_type = io_subchannel_ids,
 	.irq = io_subchannel_irq,
-- 
2.47.3

