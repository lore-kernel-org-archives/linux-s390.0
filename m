Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621392;
	b=TtC4SJ4PANXRdSCmIuh+uF9mOgnj87xWBilsjUHgp9qV47kU6n1xO03dPpLK9MDSPmK2
	 yI67CpeOR3UlO1XqCm3yAI5aXCT5Kj3QWgCC5RFQozI1HP2BEPY7rVUz+Nlr7mfRxD/Bz
	 +8U6I5vG/rfGP8xP1YR8JwP77S6OkL3XrkENwmAWENy3Lt5flHv342J8l0wv/hXbTMZ29
	 7D2phI+fBvpiFJWO8eDTgpQ60PGPJ+fov/UXktHYuCZrVyCa5QswDYzsR6nia3B9kMpuk
	 3c1ZKC9nrzn5iDu07k1Cun/+M1v94jQShRNZYvkBq3M1O/eoqbJlhxnVI3mMAF8Tm+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621392;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CFCzRtJAUihvueXPBV9g3evjzMKP2Fa0HIAxs9n8mnE=;
	b=BDNXMs5/B4Db3HI3ja93nuy6ESsVy9XEpJb6dFw2GQsgS0XStFEW1zEau271UJVQbKOQ
	 9zq2uCYk7Cmd/aAc6wNuJEPjAO9Nf8XiCcpYZYZ7erTanck68wov45Md4ZLHIt0bQTWNy
	 lrFWSqqdq+tVit2Nu7wU3QS4ueqy7RpupHaemS1ShZOf6sQnvuv6PwwPch9I+BgHsZOkg
	 gUtN/csNsvEuKMxjZOkClAuXBUQAEBdmwyNEtHbZvP7fO0zv8Gb7VW7D5fdF8nQnIE4Mp
	 Ug94TIgpsFB6NDNIggEJ/3bqm5SSb519VimhWhH12/9Nlp4+L2j8dq/ytLo37PkRafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="P3s1ll/K";
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E2B60A2606;
	Wed, 30 Dec 2026 09:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E2B60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P3s1ll/K
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621385; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=CFCzRtJAUihvueXPBV9g3evjzMKP2Fa0HIAxs9n8mnE=;
	b=P3s1ll/KZbdcvprF4OueCIj6vmqwvVmbiKg/oFspTjZqYcMHllmSHsWYVb1tQ99LGsZS+Rz60xdC6UL0bYK/AGX5/vnQ+iQD1vQ8PmUuN90HCpQVIjjRtect2CzgVAGxd/GLAfCwwPn9h5aq/nB2zTqlBBcOPwNyvtqeGFkmHm8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R391e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfS5_1798621382;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfS5_1798621382 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:03:03 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
	"Oliver O'Halloran" <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Matt Evans <mattev@meta.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v4 8/9] VFIO: PCI: Retain reset slot references
Date: Wed, 30 Dec 2026 17:02:33 +0800
Message-ID: <d4f9b4c7e92141b359eb3622e90f438e1a70081c.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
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

Use a stable PCI slot identity for device-set membership throughout the
VFIO device lifetime rather than choosing slot or bus membership from a
transient reset probe result. Retain the slot kobject returned by
pci_probe_reset_dev_slot().

Keep using device-based helpers for reset probing and fail closed when
the devices affected by a slot or bus reset are not all in the device
set. Release the retained reference after the device set is torn down,
while holding pci_slot_mutex.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c                |  1 +
 drivers/vfio/pci/vfio_pci_core.c | 55 ++++++++++++++++++++++++--------
 include/linux/vfio_pci_core.h    |  1 +
 3 files changed, 43 insertions(+), 14 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 4483d404fc68..9c3f02e71a52 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -38,6 +38,7 @@
 #include "pci.h"
 
 DEFINE_MUTEX(pci_slot_mutex);
+EXPORT_SYMBOL_GPL(pci_slot_mutex);
 
 const char *pci_power_names[] = {
 	"error", "D0", "D1", "D2", "D3hot", "D3cold", "unknown",
diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 677d44d0b892..2417fa4e4203 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -961,6 +961,7 @@ struct vfio_pci_walk_info {
 	int (*fn)(struct pci_dev *pdev, void *data);
 	void *data;
 	struct pci_dev *pdev;
+	struct pci_slot *slot_obj;
 	bool slot;
 	int ret;
 };
@@ -969,7 +970,8 @@ static int vfio_pci_walk_wrapper(struct pci_dev *pdev, void *data)
 {
 	struct vfio_pci_walk_info *walk = data;
 
-	if (!walk->slot || vfio_pci_dev_below_slot(pdev, walk->pdev->slot))
+	if (!walk->slot ||
+	    (walk->slot_obj && vfio_pci_dev_below_slot(pdev, walk->slot_obj)))
 		walk->ret = walk->fn(pdev, walk->data);
 
 	return walk->ret;
@@ -984,7 +986,17 @@ static int vfio_pci_for_each_slot_or_bus(struct pci_dev *pdev,
 		.fn = fn, .data = data, .pdev = pdev, .slot = slot, .ret = 0,
 	};
 
-	pci_walk_bus(pdev->bus, vfio_pci_walk_wrapper, &walk);
+	mutex_lock(&pci_slot_mutex);
+	walk.slot_obj = pdev->slot;
+	if (walk.slot_obj && !kobject_get_unless_zero(&walk.slot_obj->kobj))
+		walk.slot_obj = NULL;
+	if (slot && !walk.slot_obj)
+		walk.ret = -ENOTTY;
+	else
+		pci_walk_bus(pdev->bus, vfio_pci_walk_wrapper, &walk);
+	if (walk.slot_obj)
+		kobject_put(&walk.slot_obj->kobj);
+	mutex_unlock(&pci_slot_mutex);
 
 	return walk.ret;
 }
@@ -1351,7 +1363,7 @@ static int vfio_pci_ioctl_get_pci_hot_reset_info(
 	hdr.flags = 0;
 
 	/* Can we do a slot or bus reset or neither? */
-	if (!pci_probe_reset_slot(vdev->pdev->slot))
+	if (!pci_probe_reset_dev(vdev->pdev))
 		slot = true;
 	else if (pci_probe_reset_bus(vdev->pdev->bus))
 		return -ENODEV;
@@ -1503,7 +1515,7 @@ static int vfio_pci_ioctl_pci_hot_reset(struct vfio_pci_core_device *vdev,
 		return -EINVAL;
 
 	/* Can we do a slot or bus reset or neither? */
-	if (!pci_probe_reset_slot(vdev->pdev->slot))
+	if (!pci_probe_reset_dev(vdev->pdev))
 		slot = true;
 	else if (pci_probe_reset_bus(vdev->pdev->bus))
 		return -ENODEV;
@@ -2331,6 +2343,12 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
 	struct vfio_pci_core_device *vdev =
 		container_of(core_vdev, struct vfio_pci_core_device, vdev);
 
+	if (vdev->slot_kobj) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(vdev->slot_kobj);
+		vdev->slot_kobj = NULL;
+		mutex_unlock(&pci_slot_mutex);
+	}
 	vfio_pci_free_excluded_ranges(vdev);
 	mutex_destroy(&vdev->igate);
 	mutex_destroy(&vdev->ioeventfds_lock);
@@ -2343,6 +2361,7 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 {
 	struct pci_dev *pdev = vdev->pdev;
 	struct device *dev = &pdev->dev;
+	struct pci_slot *reset_slot = NULL;
 	int ret;
 
 	/* Drivers must set a name.  Required for sequestering SR-IOV VFs */
@@ -2380,18 +2399,26 @@ int vfio_pci_core_register_device(struct vfio_pci_core_device *vdev)
 
 	if (pci_is_root_bus(pdev->bus) || pdev->is_virtfn) {
 		ret = vfio_assign_device_set(&vdev->vdev, vdev);
-	} else if (!pci_probe_reset_slot(pdev->slot)) {
-		ret = vfio_assign_device_set(&vdev->vdev, pdev->slot);
 	} else {
-		/*
-		 * If there is no slot reset support for this device, the whole
-		 * bus needs to be grouped together to support bus-wide resets.
-		 */
-		ret = vfio_assign_device_set(&vdev->vdev, pdev->bus);
+		/* Device-set membership must not change with transient reset support. */
+		pci_probe_reset_dev_slot(pdev, &reset_slot);
+		if (reset_slot) {
+			ret = vfio_assign_device_set(&vdev->vdev, reset_slot);
+			vdev->slot_kobj = &reset_slot->kobj;
+		} else {
+			ret = vfio_assign_device_set(&vdev->vdev, pdev->bus);
+		}
 	}
 
-	if (ret)
+	if (ret) {
+		if (reset_slot) {
+			mutex_lock(&pci_slot_mutex);
+			kobject_put(&reset_slot->kobj);
+			mutex_unlock(&pci_slot_mutex);
+			vdev->slot_kobj = NULL;
+		}
 		return ret;
+	}
 	ret = vfio_pci_vf_init(vdev);
 	if (ret)
 		return ret;
@@ -2586,12 +2613,12 @@ vfio_pci_dev_set_resettable(struct vfio_device_set *dev_set)
 				vdev.dev_set_list)->pdev;
 
 	/* pci_reset_bus() is supported */
-	if (pci_probe_reset_slot(pdev->slot) && pci_probe_reset_bus(pdev->bus))
+	if (pci_probe_reset_dev(pdev) && pci_probe_reset_bus(pdev->bus))
 		return NULL;
 
 	if (vfio_pci_for_each_slot_or_bus(pdev, vfio_pci_is_device_in_set,
 					  dev_set,
-					  !pci_probe_reset_slot(pdev->slot)))
+					  !pci_probe_reset_dev(pdev)))
 		return NULL;
 	return pdev;
 }
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index e1c5dfb8b193..4737e04cc032 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -110,6 +110,7 @@ static inline int vfio_pci_core_get_dmabuf_phys(
 struct vfio_pci_core_device {
 	struct vfio_device	vdev;
 	struct pci_dev		*pdev;
+	struct kobject		*slot_kobj;
 	const struct vfio_pci_device_ops *pci_ops;
 	void __iomem		*barmap[PCI_STD_NUM_BARS];
 	bool			bar_mmap_supported[PCI_STD_NUM_BARS];
-- 
2.47.3

