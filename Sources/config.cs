
using UnityEngine;

public class Aimbot : MonoBehaviour
{
    [Header("Settings")]
    public Camera playerCamera;
    public float aimRange = 700f;
    public float aimSpeed = 5f;
    public float aimFOV = 120f;

    [Header("Controls")]
    public KeyCode toggleKey = KeyCode.F;

    private bool aimEnabled = false;

    void Update()
    {
        if (Input.GetKeyDown(toggleKey))
        {
            aimEnabled = !aimEnabled;
        }

        if (!aimEnabled || playerCamera == null)
            return;

        Transform target = FindTarget();

        if (target != null)
        {
            AimAt(target);
        }
    }

    Transform FindTarget()
    {
        GameObject[] enemies =
            GameObject.FindGameObjectsWithTag("Enemy");

        Transform bestTarget = null;
        float bestAngle = aimFOV;

        foreach (GameObject enemy in enemies)
        {
            if (enemy == null) continue;

            Transform head = enemy.transform.Find("Head");

            Transform target = head != null
                ? head
                : enemy.transform;

            float distance = Vector3.Distance(
                playerCamera.transform.position,
                target.position
            );

            if (distance > aimRange)
                continue;

            Vector3 direction =
                target.position -
                playerCamera.transform.position;

            float angle = Vector3.Angle(
                playerCamera.transform.forward,
                direction
            );

            if (angle < bestAngle)
            {
                bestAngle = angle;
                bestTarget = target;
            }
        }

        return bestTarget;
    }

    void AimAt(Transform target)
    {
        Vector3 direction =
            target.position -
            playerCamera.transform.position;

        Quaternion rotation =
            Quaternion.LookRotation(direction);

        playerCamera.transform.rotation =
            Quaternion.Slerp(
                playerCamera.transform.rotation,
                rotation,
                aimSpeed * Time.deltaTime
            );
    }
}
